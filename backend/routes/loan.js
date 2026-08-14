const express = require("express");
const router = express.Router();
const db = require("./firebase");
const { computeLoanEligibility } = require("../services/loanEligibilityService");
const { computeRepaymentPlan } = require("../services/repaymentEngine"); // ⭐ NEW IMPORT

// 1️⃣ Investor requests a loan
router.post("/loans/request", async (req, res) => {
  try {
    const { investorId, amount } = req.body;

    const investorRef = db.collection("Investors").doc(investorId);
    const investorSnap = await investorRef.get();

    if (!investorSnap.exists) {
      return res.status(404).json({ error: "Investor not found" });
    }

    const investor = investorSnap.data();
    const eligibility = computeLoanEligibility(investor);

    if (amount > eligibility.maxLoanEligible) {
      return res.status(400).json({
        error: "Requested amount exceeds max eligible",
        maxLoanEligible: eligibility.maxLoanEligible,
      });
    }

    const loanRef = db.collection("Loans").doc();
    await loanRef.set({
      loanId: loanRef.id,
      investorId,
      requestedAmount: amount,
      status: "requested",
      eligibilitySnapshot: eligibility,
      createdAt: new Date(),
      updatedAt: new Date(),
    });

    res.json({
      loanId: loanRef.id,
      status: "requested",
      eligibility,
    });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: "Failed to request loan" });
  }
});

// 2️⃣ Admin approves loan
router.post("/loans/:id/approve", async (req, res) => {
  try {
    const id = req.params.id;
    const { approvedAmount, apy, repaymentPlan, termMonths = 60 } = req.body;

    const loanRef = db.collection("Loans").doc(id);
    const loanSnap = await loanRef.get();

    if (!loanSnap.exists) {
      return res.status(404).json({ error: "Loan not found" });
    }

    // ⭐ Compute repayment snapshot based on admin override
    const repaymentSnapshot = computeRepaymentPlan({
      principal: approvedAmount,
      apy,
      termMonths,
      repaymentType: repaymentPlan,
    });

    await loanRef.update({
      approvedAmount,
      apy,
      approvedRepaymentType: repaymentPlan,
      approvedTermMonths: termMonths,
      repaymentSnapshot, // ⭐ store full repayment details
      totalPaid: 0,
      remainingBalance: approvedAmount,
      status: "active",
      updatedAt: new Date(),
    });

    res.json({ status: "active", repaymentSnapshot });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: "Failed to approve loan" });
  }
});

// 3️⃣ Repayment posting
router.post("/loans/:id/pay", async (req, res) => {
  try {
    const id = req.params.id;
    const { amount, method } = req.body;

    const loanRef = db.collection("Loans").doc(id);
    const loanSnap = await loanRef.get();

    if (!loanSnap.exists) {
      return res.status(404).json({ error: "Loan not found" });
    }

    const loan = loanSnap.data();

    const paymentRef = loanRef.collection("payments").doc();
    await paymentRef.set({
      amount,
      method,
      status: "posted",
      timestamp: new Date(),
    });

    const newTotalPaid = (loan.totalPaid || 0) + amount;
    let remainingBalance = loan.remainingBalance || loan.approvedAmount;

    switch (loan.approvedRepaymentType) {
      case "interest_only":
        // Only interest payments reduce nothing; principal due at maturity
        remainingBalance = loan.approvedAmount;
        break;

      case "balloon":
        // Same as interest-only until final payment; check maturity
        if (newTotalPaid >= (loan.repaymentSnapshot.totalPaid || 0)) {
          remainingBalance = 0; // balloon principal cleared
        } else {
          remainingBalance = loan.approvedAmount;
        }
        break;

      case "fixed_principal":
      case "amortized":
      default:
        remainingBalance = (loan.approvedAmount || 0) - newTotalPaid;
        break;
    }

    await loanRef.update({
      totalPaid: newTotalPaid,
      remainingBalance,
      updatedAt: new Date(),
      status: remainingBalance <= 0 ? "closed" : loan.status,
    });

    res.json({
      totalPaid: newTotalPaid,
      remainingBalance,
      status: remainingBalance <= 0 ? "closed" : loan.status,
    });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: "Failed to post payment" });
  }
});

module.exports = router;
