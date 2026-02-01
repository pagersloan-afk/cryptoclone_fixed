// Simple Node.js Express CORS proxy for CoinGecko/Binance
const express = require('express');
const request = require('request');
const app = express();

app.use((req, res, next) => {
  res.header('Access-Control-Allow-Origin', '*');
  res.header('Access-Control-Allow-Headers', 'Origin, X-Requested-With, Content-Type, Accept');
  next();
});

app.get('/proxy', (req, res) => {
  const url = req.query.url;
  if (!url) return res.status(400).send('No url provided');
  request({ url, headers: { 'User-Agent': 'Mozilla/5.0' } })
    .on('error', err => res.status(500).send('Proxy error: ' + err.message))
    .pipe(res);
});

const PORT = process.env.PORT || 8080;
app.listen(PORT, () => console.log('CORS Proxy running on port ' + PORT));
