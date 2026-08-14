// backend/services/repaymentEngine.js

const { toNumber } = require("./loanEligibilityService");

/**
 * Compute repayment plan based on repayment type.
 * Supported types: amortized, interest_only, balloon, fixed_principal
 */
function computeRepaymentPlan({ principal, apy, termMonths = 60, repaymentType = "amortized" }) {
  const P = toNumber(principal);
  const annualRate = apy / 100;
  const r = annualRate / 12;

  if (P <= 0 || r < 0) {
    return {
      principal: P,
      apy,
      monthlyPayment: 0,
      totalInterest: 0,
      totalPaid: 0,
      months: termMonths,
    };
  }

  switch (repaymentType) {
    case "interest_only": {
      const monthlyInterest = P * r;
      return {
        principal: P,
        apy,
        monthlyPayment: Number(monthlyInterest.toFixed(2)),
        totalInterest: Number((monthlyInterest * termMonths).toFixed(2)),
        totalPaid: Number((monthlyInterest * termMonths + P).toFixed(2)),
        months: termMonths,
        balloon: P,
      };
    }

    case "balloon": {
      const monthlyInterest = P * r;
      return {
        principal: P,
        apy,
        monthlyPayment: Number(monthlyInterest.toFixed(2)),
        totalInterest: Number((monthlyInterest * termMonths).toFixed(2)),
        totalPaid: Number((monthlyInterest * termMonths + P).toFixed(2)),
        months: termMonths,
        balloon: P,
      };
    }

    case "fixed_principal": {
      const principalPart = P / termMonths;
      const monthlyPayment = principalPart + (P * r);
      return {
        principal: P,
        apy,
        monthlyPayment: Number(monthlyPayment.toFixed(2)),
        totalInterest: Number(((P * r) * termMonths).toFixed(2)),
        totalPaid: Number((P + (P * r * termMonths)).toFixed(2)),
        months: termMonths,
      };
    }

    case "amortized":
    default: {
      const factor = (r * Math.pow(1 + r, termMonths)) / (Math.pow(1 + r, termMonths) - 1);
      const amortPayment = P * factor;
      return {
        principal: P,
        apy,
        monthlyPayment: Number(amortPayment.toFixed(2)),
        totalInterest: Number((amortPayment * termMonths - P).toFixed(2)),
        totalPaid: Number((amortPayment * termMonths).toFixed(2)),
        months: termMonths,
      };
    }
  }
}

module.exports = { computeRepaymentPlan };
