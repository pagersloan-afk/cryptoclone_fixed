// backend/services/loanEligibilityService.js

const { computeRepaymentPlan } = require("./repaymentEngine");

/**
 * Experience tiers → base loan caps
 * All values in USD.
 */
const EXPERIENCE_BASE_CAP = {
  Beginner: 250_000,
  Fair: 1_000_000,
  Good: 3_000_000,
  Excellent: 5_000_000,
};

/**
 * Normalize numeric fields that may come as strings.
 */
function toNumber(value) {
  if (value === null || value === undefined) return 0;
  if (typeof value === 'number') return value;
  const parsed = parseFloat(String(value).replace(/[^0-9.-]/g, ''));
  return Number.isNaN(parsed) ? 0 : parsed;
}

/**
 * Compute income score (0–25)
 */
function computeIncomeScore(income) {
  const inc = toNumber(income);
  const score = (inc / 100_000) * 25;
  return Math.min(Math.max(score, 0), 25);
}

/**
 * Compute net worth score (0–25)
 */
function computeNetWorthScore(netWorth) {
  const nw = toNumber(netWorth);
  const score = (nw / 200_000) * 25;
  return Math.min(Math.max(score, 0), 25);
}

/**
 * Experience score (0–30)
 */
function computeExperienceScore(experience) {
  switch ((experience || '').trim()) {
    case 'Excellent':
      return 30;
    case 'Good':
      return 25;
    case 'Fair':
      return 15;
    case 'Beginner':
    default:
      return 5;
  }
}

/**
 * Portfolio score (0–25) based on totalGrowth
 */
function computePortfolioScore(totalGrowth) {
  const tg = toNumber(totalGrowth);
  const score = (tg / 100) * 25;
  return Math.min(Math.max(score, 0), 25);
}

/**
 * Compute eligibilityScore (0–100)
 */
function computeEligibilityScore({ income, netWorth, experience, totalGrowth }) {
  const incomeScore = computeIncomeScore(income);
  const netWorthScore = computeNetWorthScore(netWorth);
  const experienceScore = computeExperienceScore(experience);
  const portfolioScore = computePortfolioScore(totalGrowth);

  let eligibilityScore = incomeScore + netWorthScore + experienceScore + portfolioScore;
  eligibilityScore = Math.min(Math.max(eligibilityScore, 0), 100);

  return {
    eligibilityScore,
    breakdown: {
      incomeScore,
      netWorthScore,
      experienceScore,
      portfolioScore,
    },
  };
}

/**
 * Compute base cap from experience.
 */
function getBaseCap(experience) {
  const key = (experience || '').trim();
  return EXPERIENCE_BASE_CAP[key] || EXPERIENCE_BASE_CAP.Beginner;
}

/**
 * Compute maxLoanEligible (capped at 5M)
 */
function computeMaxLoanEligible({ experience, eligibilityScore }) {
  const baseCap = getBaseCap(experience);
  const factor = 0.4 + 0.6 * (eligibilityScore / 100); // 40–100% of base cap
  let maxLoanEligible = baseCap * factor;
  maxLoanEligible = Math.min(maxLoanEligible, 5_000_000);
  return Math.round(maxLoanEligible);
}

/**
 * Compute averageYield from totalInvested + totalReturns
 */
function computeAverageYield({ totalInvested, totalReturns }) {
  const invested = toNumber(totalInvested);
  const returns = toNumber(totalReturns);
  if (invested <= 0) return 0;

  const gain = returns - invested;
  const avgYield = (gain / invested) * 100;
  return Number(avgYield.toFixed(2));
}

/**
 * Compute APY from averageYield, with floor/cap and slight score adjustment.
 */
function computeApy({ averageYield, eligibilityScore }) {
  let apy = averageYield;

  // Floor at 5%, cap at 25%
  apy = Math.max(apy, 5);
  apy = Math.min(apy, 25);

  // Slight discount for high eligibility
  const discount = (eligibilityScore / 100) * 2; // up to 2% off
  apy = apy - discount;

  apy = Math.max(apy, 4); // never below 4%
  return Number(apy.toFixed(2));
}

/**
 * Main engine: given investor document, compute all derived fields.
 * Now listens to repaymentType (defaults to amortized if not set).
 */
function computeLoanEligibility(investorDoc) {
  const {
    experience,
    income,
    netWorth,
    totalGrowth,
    totalInvested,
    totalReturns,
    requestedRepaymentType, // investor’s chosen type
    requestedTermMonths = 60,
  } = investorDoc;

  const { eligibilityScore, breakdown } = computeEligibilityScore({
    income,
    netWorth,
    experience,
    totalGrowth,
  });

  const maxLoanEligible = computeMaxLoanEligible({
    experience,
    eligibilityScore,
  });

  const averageYield = computeAverageYield({
    totalInvested,
    totalReturns,
  });

  const apy = computeApy({
    averageYield,
    eligibilityScore,
  });

  // ⭐ Use repaymentEngine with repaymentType
  const repaymentPlan = computeRepaymentPlan({
    principal: maxLoanEligible,
    apy,
    termMonths: requestedTermMonths,
    repaymentType: requestedRepaymentType || "amortized",
  });

  return {
    eligibilityScore,
    eligibilityBreakdown: breakdown,
    maxLoanEligible,
    averageYield,
    apy,
    repaymentPlan,
  };
}

module.exports = {
  computeLoanEligibility,
  toNumber, // export so repaymentEngine can reuse
};
