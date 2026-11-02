'use strict';

const express = require('express');
const nodemailer = require('nodemailer');
const admin = require('firebase-admin');

// Reuse the project's existing Firebase Admin initialization.
require('./firebase');

const router = express.Router();

function escapeHtml(value) {
  return String(value ?? '').replace(/[&<>"']/g, (char) => ({
    '&': '&amp;',
    '<': '&lt;',
    '>': '&gt;',
    '"': '&quot;',
    "'": '&#39;',
  })[char]);
}

router.post('/login-notification', async (req, res) => {
  try {
    const authorization = req.headers.authorization || '';
    const match = authorization.match(/^Bearer\s+(.+)$/i);

    if (!match) {
      return res.status(401).json({ success: false, message: 'Missing Firebase ID token.' });
    }

    const decodedToken = await admin.auth().verifyIdToken(match[1], true);

    if (!decodedToken.email || decodedToken.email_verified !== true) {
      return res.status(403).json({
        success: false,
        message: 'A verified account email is required for login notifications.',
      });
    }

    const emailUser = process.env.EMAIL_USER;
    const emailPass = process.env.EMAIL_PASS;

    if (!emailUser || !emailPass) {
      console.error('Login notification is not configured: EMAIL_USER/EMAIL_PASS missing.');
      return res.status(503).json({
        success: false,
        message: 'Login notification email is not configured on the server.',
      });
    }

    const transporter = nodemailer.createTransport({
      host: 'smtp.hostinger.com',
      port: 465,
      secure: true,
      auth: {
        user: emailUser,
        pass: emailPass,
      },
    });

    const recipient = decodedToken.email;
    const loginTime = new Date().toLocaleString('en-US', {
      dateStyle: 'full',
      timeStyle: 'long',
      timeZone: 'UTC',
    });
    const ipAddress = req.headers['x-forwarded-for']?.split(',')[0]?.trim()
      || req.socket?.remoteAddress
      || 'Unavailable';
    const userAgent = req.headers['user-agent'] || 'Unavailable';

    await transporter.sendMail({
      from: {
        name: 'IGEG Vault Security',
        address: emailUser,
      },
      to: recipient,
      subject: 'New sign-in to your IGEG Vault account',
      text: [
        'A successful sign-in to your IGEG Vault account was detected.',
        '',
        `Account: ${recipient}`,
        `Time (UTC): ${loginTime}`,
        `IP address: ${ipAddress}`,
        `Device/browser: ${userAgent}`,
        '',
        'If this was not you, please secure your account and change your password.',
      ].join('\n'),
      html: `
        <div style="font-family:Arial,sans-serif;line-height:1.6;color:#142638;max-width:600px;margin:auto">
          <div style="background:#4E0C0F;color:#fff;padding:22px 26px">
            <h2 style="margin:0">IGEG Vault Security Alert</h2>
          </div>
          <div style="padding:24px;border:1px solid #e5e7eb">
            <p>A successful sign-in to your IGEG Vault account was detected.</p>
            <p><strong>Account:</strong> ${escapeHtml(recipient)}</p>
            <p><strong>Time (UTC):</strong> ${escapeHtml(loginTime)}</p>
            <p><strong>IP address:</strong> ${escapeHtml(ipAddress)}</p>
            <p><strong>Device/browser:</strong> ${escapeHtml(userAgent)}</p>
            <p>If this was not you, please secure your account and change your password.</p>
          </div>
        </div>
      `,
    });

    return res.status(200).json({ success: true, message: 'Login notification sent.' });
  } catch (error) {
    console.error('Login notification failed:', error);
    return res.status(500).json({
      success: false,
      message: 'Unable to send login notification.',
    });
  }
});

module.exports = router;
