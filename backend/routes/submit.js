console.log('✅ submit.js loaded'); 

const express = require('express');
const router = express.Router();
const multer = require('multer');
const upload = multer();

const db = require('./firebase');

// 🔹 Email Transporter (Hostinger SMTP)
const nodemailer = require("nodemailer");

const emailUser = process.env.EMAIL_USER;
const emailPass = process.env.EMAIL_PASS;

if (!emailUser || !emailPass) {
  console.error("❌ Form notifications are not configured: EMAIL_USER/EMAIL_PASS missing.");
}

const transporter = nodemailer.createTransport({
  host: "smtp.hostinger.com",
  port: 465,
  secure: true,
  auth: {
    user: emailUser,
    pass: emailPass
  }
});


// 🔹 Generic Firestore Writer + Email Notification
const saveLoanApplication = async (data, req, res, label) => {
  try {
    console.log(`📥 Received ${label} submission`);
    console.log('🔎 Raw request body:', req.body);
    console.log('🔎 Parsed data object:', data);

    // Build payload and strip out undefined values
    const payload = Object.fromEntries(
      Object.entries({
        ...data,
        type: label,
        submittedAt: new Date(),
        ip: req.ip,
        referenceId: `${label.replace(/\s+/g, '')}-${Math.floor(Math.random() * 1000000)}`
      }).filter(([_, v]) => v !== undefined)
    );

    console.log('📝 Firestore payload (cleaned):', payload);

    // 🔹 Save to Firestore
    const ref = await db.collection('loanApplications').add(payload);
    console.log(`✅ Firestore write success for ${label}, doc ID: ${ref.id}`);

    // 🔹 Send Email Notification
    await transporter.sendMail({
      from: {
        name: "IGEG Vault",
        address: emailUser
      },
      // Internal application alerts go to the production mailbox by default.
      // Set NOTIFICATION_TO only if you intentionally want a different recipient.
      to: process.env.NOTIFICATION_TO || emailUser,
      replyTo: typeof data.email === "string" && data.email.includes("@")
        ? data.email
        : undefined,
      subject: `New ${label} Submission`,
      html: `
        <h2>New ${label} Submission</h2>
        <p><strong>Reference ID:</strong> ${payload.referenceId}</p>
        <p><strong>Submitted At:</strong> ${payload.submittedAt}</p>
        <hr>
        <pre style="font-size:14px; white-space:pre-wrap;">${JSON.stringify(payload, null, 2)}</pre>
      `
    });

    console.log(`📧 Email sent for ${label}`);

    // 🔹 Return HTML success message
    res.status(200).send(`
      <div style="background:#f4fdf8; border:1px solid #cce5d8; padding:24px; border-radius:8px; font-family:sans-serif;">
        <h2 style="color:#00704A; margin-top:0;">✅ ${label} Application Received</h2>
        <p>Thank you for submitting your <strong>${label}</strong> application.</p>
        <p>Your information has been securely stored in our system. Our team will review it shortly.</p>
        <hr style="margin:16px 0;" />
        <p style="font-size:0.95em; color:#555;">
          Submission Timestamp: <strong>${new Date().toLocaleString()}</strong><br />
          Reference ID: <strong>#${payload.referenceId}</strong>
        </p>
      </div>
    `);

  } catch (error) {
    console.error(`❌ Error while saving ${label}:`, error);

    res.status(500).send(`
      <div style="background:#fff4f4; border:1px solid #f5c2c7; padding:24px; border-radius:8px; font-family:sans-serif;">
        <h2 style="color:#B00020; margin-top:0;">❌ ${label} Submission Failed</h2>
        <p>We encountered an issue while processing your <strong>${label}</strong> application. Please try again later.</p>
      </div>
    `);
  }
};



// 🔹 Fix & Flip
router.post('/submit-fix-flip', async (req, res) => {
  const data = req.body;

  await saveLoanApplication({
    fullName: data.fullName,
    email: data.email,
    propertyLocation: data.propertyLocation,
    estimatedARV: data.estimatedARV,
    loanAmount: data.loanAmount,
    repaymentType: data.repaymentType,
    repaymentFrequency: data.repaymentFrequency,
    repaymentTerm: data.repaymentTerm,
    broker: data.broker,
    firstName: data.firstName,
    lastName: data.lastName,
    homePhone: data.homePhone,
    cellPhone: data.cellPhone,
    coBorrower: data.coBorrower,
    citizenship: data.citizenship,
    creditScore: data.creditScore,
    borrowerType: data.borrowerType,
    bankrupt: data.bankrupt,
    lawsuits: data.lawsuits,
    felony: data.felony,
    foreclosure: data.foreclosure,
    experience: data.experience,
    constructionExperience: data.constructionExperience,
    licenses: data.licenses,
    purchaseAgreement: data.purchaseAgreement
  }, req, res, 'Fix & Flip Loan');
});


// 🔹 DSCR Rental
router.post('/submit-dscr', async (req, res) => {
  const data = req.body;

  await saveLoanApplication({
    fullName: data.fullName,
    email: data.email,
    propertyLocation: data.propertyLocation,
    loanAmount: data.loanAmount,
    dscrRatio: data.dscrRatio,
    repaymentTerm: data.repaymentTerm,
    borrowerType: data.borrowerType,
    creditScore: data.creditScore,
    experience: data.experience
  }, req, res, 'DSCR Rental Loan');
});


// 🔹 New Construction
// Keep both paths active: the Flutter app currently posts to /submit-construction,
// while older clients may still use /submit-new-construction.
const handleNewConstructionSubmission = async (req, res) => {
  const data = req.body;

  await saveLoanApplication({
    fullName: data.fullName,
    email: data.email,
    propertyLocation: data.propertyLocation,
    constructionBudget: data.constructionBudget,
    loanAmount: data.loanAmount,
    repaymentTerm: data.repaymentTerm,
    constructionExperience: data.constructionExperience,
    licenses: data.licenses,
    purchaseAgreement: data.purchaseAgreement
  }, req, res, 'New Construction Loan');
};

router.post('/submit-new-construction', handleNewConstructionSubmission);
router.post('/submit-construction', handleNewConstructionSubmission);


// 🔹 Rental Loan
router.post('/submit-rental', async (req, res) => {
  const data = req.body;

  await saveLoanApplication({
    fullName: data.fullName,
    email: data.email,
    propertyLocation: data.propertyLocation,
    estimatedARV: data.estimatedARV,
    loanAmount: data.loanAmount,
    repaymentType: data.repaymentType,
    repaymentFrequency: data.repaymentFrequency,
    repaymentTerm: data.repaymentTerm,
    broker: data.broker,
    borrowerType: data.borrowerType,
    creditScore: data.creditScore,
    experience: data.experience
  }, req, res, 'Rental Loan');
});


// 🔹 Personal Loan
router.post('/submit-personal', upload.none(), async (req, res) => {
  const data = req.body;

  await saveLoanApplication({
    fullName: data.fullName,
    email: data.email,
    phone: data.phone,
    dob: data.dob,
    ssn: data.ssn,
    loanAmount: data.loanAmount,
    loanPurpose: data.loanPurpose,
    repaymentTerm: data.repaymentTerm,
    employmentStatus: data.employmentStatus,
    annualIncome: data.annualIncome,
    creditScore: data.creditScore,
    address: data.address,
    city: data.city,
    state: data.state,
    zip: data.zip
  }, req, res, 'Personal Loan');
});


// 🔹 Auto Loan
router.post('/submit-auto', upload.none(), async (req, res) => {
  const data = req.body;

  await saveLoanApplication({
    fullName: data.fullName,
    email: data.email,
    phone: data.phone,
    dob: data.dob,
    ssn: data.ssn,
    vehicleType: data.vehicleType,
    vehicleMakeModel: data.vehicleMakeModel,
    vehicleYear: data.vehicleYear,
    vehiclePrice: data.vehiclePrice,
    downPayment: data.downPayment,
    loanAmount: data.loanAmount,
    repaymentTerm: data.repaymentTerm,
    annualIncome: data.annualIncome,
    employmentStatus: data.employmentStatus,
    creditScore: data.creditScore,
    address: data.address,
    city: data.city,
    state: data.state,
    zip: data.zip
  }, req, res, 'Auto Loan');
});


// 🔹 Business Loan
router.post('/submit-business', upload.none(), async (req, res) => {
  const data = req.body;

  await saveLoanApplication({
    fullName: data.fullName,
    email: data.email,
    companyPhone: data.companyPhone,
    companyName: data.companyName,
    dbaSame: data.dbaSame,
    country: data.country,
    address: data.address,
    city: data.city,
    zip: data.zip,
    website: data.website,
    industryType: data.industryType,
    legalEntityType: data.legalEntityType,
    ownershipLength: data.ownershipLength,
    taxId: data.taxId,
    startMonth: data.startMonth,
    startDay: data.startDay,
    startYear: data.startYear,
    stateOfIncorporation: data.stateOfIncorporation,
    loanAmount: data.loanAmount,
    fundingPurpose: Array.isArray(data.fundingPurpose) ? data.fundingPurpose.join(', ') : data.fundingPurpose,
    repaymentTerm: data.repaymentTerm,
    annualRevenue: data.annualRevenue,
    creditScore: data.creditScore
  }, req, res, 'Business Loan');
});


// 🔹 Equity Loan
router.post('/submit-equity', upload.none(), async (req, res) => {
  const data = req.body;

  await saveLoanApplication({
    loanType: data.loanType,
    companyName: data.companyName,
    legalStructure: data.legalStructure,
    companyEmail: data.companyEmail,
    companyPhone: data.companyPhone,
    contactPerson: data.contactPerson,
    contactTitle: data.contactTitle,
    website: data.website,
    businessDescription: data.businessDescription,
    currentRevenue: data.currentRevenue,
    currentMargin: data.currentMargin,
    projectedRevenue: data.projectedRevenue,
    projectedMargin: data.projectedMargin,
    investmentAmount: data.investmentAmount,
    useOfFunds: data.useOfFunds,
    equityStake: data.equityStake,
    marketPosition: data.marketPosition,
    marketGrowthFactors: data.marketGrowthFactors,
    competitiveAdvantages: data.competitiveAdvantages,
    exitStrategy: data.exitStrategy,
    exitTimeframe: data.exitTimeframe,
    regulatoryFiled: data.regulatoryFiled,
    legalIssues: data.legalIssues,
    signature: data.signature,
    signatureDate: data.signatureDate,
    issueType: data.issueType
  }, req, res, 'Equity Loan');
});


// 🔹 Contact Form
router.post('/submit-contact', upload.none(), async (req, res) => {
  const data = req.body;

  await saveLoanApplication({
    name: data.name,
    email: data.email,
    company: data.company,
    message: data.message
  }, req, res, 'Contact Form');
});


// 🔹 Mutual Fund Application Form
router.post('/submit-mutual-fund', upload.none(), async (req, res) => {
  const data = req.body;

  await saveLoanApplication({
    firstName: data.firstName,
    lastName: data.lastName,
    email: data.email,
    phone: data.phone,
    dob: data.dob,
    street: data.street,
    street2: data.street2,
    city: data.city,
    state: data.state,
    zip: data.zip,
    country: data.country,
    fundType: data.fundType,
    investmentAmount: `${data.dollars}.${data.cents}`
  }, req, res, 'Mutual Fund Application');
});

module.exports = router;
