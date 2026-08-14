require('dotenv').config();

const express = require('express');
const bodyParser = require('body-parser');
const cors = require('cors');
const path = require('path');
const fs = require('fs');

const submitRoute = require('./backend/routes/submit');
const ibmRoute = require('./backend/routes/ibm');
const loanRoute = require('./backend/routes/loan');
const loanEligibilityRoute = require('./backend/routes/loanEligibility');
const db = require('./backend/routes/firebase');

const app = express();

// Trust proxy for accurate req.ip behind Nginx
app.set('trust proxy', true);

// 🔹 Enable CORS
app.use(cors({
  origin: (origin, callback) => {
    if (!origin) return callback(null, true);
    if (
      origin.startsWith('http://localhost') ||
      origin.startsWith('http://127.0.0.1') ||
      origin === 'https://www.igegvault.com' ||
      origin === 'https://igegvault.com'
    ) {
      return callback(null, true);
    }
    return callback(new Error('Not allowed by CORS'));
  },
  methods: ['POST', 'GET'],
  allowedHeaders: ['Content-Type'],
}));


// 🔹 Body parsing
app.use(bodyParser.urlencoded({ extended: true }));
app.use(bodyParser.json());

// 🔹 Mount API routes FIRST
app.use('/api', submitRoute);
app.use('/api', ibmRoute);
app.use('/api', loanRoute);
app.use('/api', loanEligibilityRoute);

// Debug: list registered routes
console.log('Mounted submitRoute:', submitRoute);
if (app._router && app._router.stack) {
  app._router.stack.forEach(r => {
    if (r.route) {
      console.log('Registered route:', r.route.path, '-', Object.keys(r.route.methods));
    }
  });
}


// 🔹 IBM Key Validation Route
app.post('/api/validate-ibm-key', async (req, res) => {
  try {
    const { productKey } = req.body;
    console.log('🔍 Received IBM key:', productKey);
    const isValid = productKey === '2281-HTCW-6FXW-H2HR';
    res.json({ valid: isValid });
  } catch (err) {
    console.error('❌ IBM key validation error:', err);
    res.status(500).json({ error: 'Server error' });
  }
});

// 🔹 Firebase Health Check
app.get('/api/ping-firebase', async (_req, res) => {
  try {
    await db.collection('SystemConfig').limit(1).get();
    res.json({ ok: true, message: 'Firebase connected!' });
  } catch (err) {
    console.error('Firebase connection error:', err);
    res.status(500).json({ ok: false, error: err.message });
  }
});

// 🔹 Catch-all LAST (serves landing pages)
app.get(/.*/, (req, res) => {
  const requestedPath = req.path.replace(/^\/+/, '');
  const filePath = path.join(__dirname, 'landing', `${requestedPath}.html`);

  if (
    requestedPath.startsWith('app/') ||
    requestedPath.startsWith('assets/') ||
    requestedPath.endsWith('.js') ||
    requestedPath.endsWith('.png') ||
    requestedPath.endsWith('.json')
  ) {
    return res.status(404).send('File not found');
  }

  if (fs.existsSync(filePath)) {
    res.sendFile(filePath);
  } else {
    console.log(`🔁 Fallback triggered for: ${req.path}`);
    res.sendFile(path.join(__dirname, 'landing', 'index.html'));
  }
});

// ✅ Start server
const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`✅ API server running on http://localhost:${PORT}`);
});
