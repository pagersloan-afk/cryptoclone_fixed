const express = require("express");
const router = express.Router();
const db = require("./firebase");
const { computeLoanEligibility } = require("../services/loanEligibilityService");

router.post("/investors/:id/compute", async (req, res) => {
  try {
    const id = req.params.id;
    const ref = db.collection("Investors").doc(id);
    const snap = await ref.get();

    if (!snap.exists) {
      return res.status(404).json({ error: "Investor not found" });
    }

    const investor = snap.data();
    const result = computeLoanEligibility(investor);

    await ref.update({
      ...result,
      updatedAt: new Date(),
    });

    res.json(result);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: "Failed to compute eligibility" });
  }
});

module.exports = router;
