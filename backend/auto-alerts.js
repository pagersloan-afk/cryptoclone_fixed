require("dotenv").config();
const fetch = require("node-fetch");
const nodemailer = require("nodemailer");
const { createClient } = require("@supabase/supabase-js");

const supabase = createClient(
  process.env.SUPABASE_URL,
  process.env.SUPABASE_SERVICE_ROLE
);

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

async function getPrices() {
  const url =
    "https://api.coingecko.com/api/v3/simple/price?ids=bitcoin,ethereum,tether,binancecoin,solana&vs_currencies=usd";

  const res = await fetch(url);
  return await res.json();
}

async function sendEmail(email, coin, price, percent) {
  await transporter.sendMail({
    from: { name: "IGEG Vault", address: emailUser },
    to: email,
    subject: `${coin.toUpperCase()} Price Alert (${percent.toFixed(2)}%)`,
    html: `
      <h2>${coin.toUpperCase()} Price Movement</h2>
      <p>${coin.toUpperCase()} moved <strong>${percent.toFixed(2)}%</strong>.</p>
      <p>Current price: <strong>$${price}</strong></p>
    `
  });
}

async function runAutoAlerts() {
  const prices = await getPrices();

  const { data: users } = await supabase
    .from("user_price_alerts")
    .select("*");

  for (const user of users) {
    const coins = [
      { key: "btc", id: "bitcoin" },
      { key: "eth", id: "ethereum" },
      { key: "usdt", id: "tether" },
      { key: "bnb", id: "binancecoin" },
      { key: "sol", id: "solana" }
    ];

    for (const coin of coins) {
      const enabled = user[`${coin.key}_enabled`];
      if (!enabled) continue;

      const current = prices[coin.id].usd;
      const last = user[`last_${coin.key}_price`];

      if (!last) {
        await supabase
          .from("user_price_alerts")
          .update({ [`last_${coin.key}_price`]: current })
          .eq("id", user.id);
        continue;
      }

      const percent = ((current - last) / last) * 100;


      if (Math.abs(percent) >= 0.5) {
        await sendEmail(user.email, coin.id, current, percent);

        await supabase
          .from("user_price_alerts")
          .update({ [`last_${coin.key}_price`]: current })
          .eq("id", user.id);
      }
    }
  }

  return "auto alerts done";
}

module.exports = runAutoAlerts;
