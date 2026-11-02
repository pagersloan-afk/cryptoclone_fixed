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
const loginNotificationRoute = require('./backend/routes/loginNotification');
const db = require('./backend/routes/firebase');

const app = express();

// Trust proxy for accurate client IP behind Nginx or another trusted proxy.
app.set('trust proxy', true);

function isLocalDevelopmentOrigin(origin) {
  try {
    const parsed = new URL(origin);
    if (parsed.protocol !== 'http:') return false;

    const host = parsed.hostname.toLowerCase();

    if (host === 'localhost' || host === '127.0.0.1' || host === '[::1]') {
      return true;
    }

    // Permit private LAN addresses for local testing from a phone/tablet.
    return (
      /^10(?:\.\d{1,3}){3}$/.test(host) ||
      /^192\.168(?:\.\d{1,3}){2}$/.test(host) ||
      /^172\.(?:1[6-9]|2\d|3[01])(?:\.\d{1,3}){2}$/.test(host)
    );
  } catch (_) {
    return false;
  }
}

const allowedProductionOrigins = new Set([
  'https://www.igegvault.com',
  'https://igegvault.com',
]);

const corsOptions = {
  origin: (origin, callback) => {
    // Native Flutter clients and server-to-server requests may have no Origin.
    if (!origin) return callback(null, true);

    if (allowedProductionOrigins.has(origin) || isLocalDevelopmentOrigin(origin)) {
      return callback(null, true);
    }

    return callback(new Error(`Origin not allowed by CORS: ${origin}`));
  },
  methods: ['GET', 'POST', 'OPTIONS'],
  allowedHeaders: ['Content-Type', 'Authorization'],
};

app.use(cors(corsOptions));
app.use(bodyParser.urlencoded({ extended: true }));
app.use(bodyParser.json());

// Keep API routes before the landing-page catch-all.
app.use('/api', submitRoute);
app.use('/api', ibmRoute);
app.use('/api', loanRoute);
app.use('/api', loanEligibilityRoute);
app.use('/api', loginNotificationRoute);

// IBM Key Validation Route (existing behavior preserved).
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

// Firebase Health Check (existing behavior preserved).
app.get('/api/ping-firebase', async (_req, res) => {
  try {
    await db.collection('SystemConfig').limit(1).get();
    res.json({ ok: true, message: 'Firebase connected!' });
  } catch (err) {
    console.error('Firebase connection error:', err);
    res.status(500).json({ ok: false, error: err.message });
  }
});

// Catch-all LAST (serves landing pages).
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
    return res.sendFile(filePath);
  }

  console.log(`🔁 Fallback triggered for: ${req.path}`);
  return res.sendFile(path.join(__dirname, 'landing', 'index.html'));
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`✅ API server running on port ${PORT}`);
});
