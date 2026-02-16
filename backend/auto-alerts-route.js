const express = require("express");
const router = express.Router();
const { createClient } = require("@supabase/supabase-js");

console.log("🔥 auto-alerts-route.js LOADED");

const supabase = createClient(
  process.env.SUPABASE_URL,
  process.env.SUPABASE_SERVICE_ROLE
);

router.post("/sync-user", async (req, res) => {
  console.log("🔥 sync-user hit:", req.body);

  try {
    const { id, email } = req.body;

    if (!id || !email) {
      return res.status(400).json({ error: "Missing id or email" });
    }

    // Check if user already exists
    const { data: existing, error: existingError } = await supabase
      .from("user_price_alerts")
      .select("id")
      .eq("id", id)
      .maybeSingle();

    if (existingError) {
      console.error("❌ Supabase select error:", existingError);
      return res.status(500).json({ error: "Supabase select failed", details: existingError });
    }

    if (existing) {
      console.log("ℹ️ User already exists in user_price_alerts");
      return res.json({ ok: true, message: "User already synced" });
    }

    // Insert new user
    const { data, error } = await supabase
      .from("user_price_alerts")
      .insert({ id, email });

    if (error) {
      console.error("❌ Supabase insert error:", error);
      return res.status(500).json({ error: "Supabase insert failed", details: error });
    }

    console.log("✅ Supabase insert success:", data);
    res.json({ ok: true, message: "User synced" });

  } catch (err) {
    console.error("❌ sync-user server error:", err);
    res.status(500).json({ error: "Server error" });
  }
});

module.exports = router;
