require("dotenv").config();
const express = require("express");
const router = express.Router();
const fetch = require("node-fetch");
const nodemailer = require("nodemailer");
const { createClient } = require("@supabase/supabase-js");

// ----------------------
// SUPABASE CLIENT
// ----------------------
const supabase = createClient(
  process.env.SUPABASE_URL,
  process.env.SUPABASE_SERVICE_ROLE
);

// ----------------------
// EMAIL TRANSPORTER
// ----------------------
const emailUser = process.env.EMAIL_USER;
const emailPass = process.env.EMAIL_PASS;

if (!emailUser || !emailPass) {
  console.error("Email alerts are not configured: EMAIL_USER/EMAIL_PASS missing.");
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

// ----------------------
// SEND EMAIL ALERT
// ----------------------
async function sendAlert(email, price, direction) {
  await transporter.sendMail({
    from: { name: "IGEG Vault", address: emailUser },
    to: email,
    subject: `Bitcoin Price Alert: BTC just went ${direction}`,
    html: `
      <h2>Bitcoin Price Alert</h2>
      <p>BTC is now <strong>$${price}</strong>.</p>
      <p>This alert was triggered because BTC moved ${direction} your threshold.</p>
    `
  });
}

// ----------------------
// FETCH BTC PRICE
// ----------------------
async function getBTCPrice() {
  const url =
    "https://api.coingecko.com/api/v3/simple/price?ids=bitcoin&vs_currencies=usd";

  const res = await fetch(url);
  const data = await res.json();
  return data.bitcoin.usd;
}

// ----------------------
// MAIN ROUTE
// ----------------------
router.get("/check-alerts", async (req, res) => {
  try {
    const price = await getBTCPrice();

    const { data: subscribers } = await supabase
      .from("price_alert_subscribers")
      .select("*");

    for (const sub of subscribers) {
      const up = sub.threshold_up;
      const down = sub.threshold_down;
      const last = sub.last_notified_price;

      if (up && price >= up && price !== last) {
        await sendAlert(sub.email, price, "ABOVE your threshold");
        await supabase
          .from("price_alert_subscribers")
          .update({ last_notified_price: price })
          .eq("id", sub.id);
      }

      if (down && price <= down && price !== last) {
        await sendAlert(sub.email, price, "BELOW your threshold");
        await supabase
          .from("price_alert_subscribers")
          .update({ last_notified_price: price })
          .eq("id", sub.id);
      }
    }

    res.send("done");
  } catch (err) {
    console.error(err);
    res.status(500).send("error");
  }
});

// ----------------------
// EXPORT ROUTER
// ----------------------
module.exports = router;
