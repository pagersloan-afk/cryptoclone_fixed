// Simple Node.js Express CORS proxy for CoinGecko/Binance

const express = require('express');
const request = require('request');

const app = express();

app.use((req, res, next) => {
  res.header('Access-Control-Allow-Origin', '*');
  res.header(
    'Access-Control-Allow-Headers',
    'Origin, X-Requested-With, Content-Type, Accept'
  );
  res.header('Access-Control-Allow-Methods', 'GET, OPTIONS');

  if (req.method === 'OPTIONS') {
    return res.sendStatus(204);
  }

  next();
});

app.get('/proxy', (req, res) => {
  const url = req.query.url;

  if (!url) {
    return res.status(400).send('No url provided');
  }

  console.log('----------------------------------------');
  console.log('PROXY REQUEST');
  console.log('URL:', url);

  request(
    {
      url: url,
      method: 'GET',
      headers: {
        'User-Agent': 'Mozilla/5.0',
        Accept: 'application/json',
      },
      timeout: 15000,
    },
    (error, response, body) => {
      if (error) {
        console.error('PROXY ERROR:', error);
        console.log('----------------------------------------');

        return res.status(500).send(
          'Proxy error: ' + error.message
        );
      }

      console.log('UPSTREAM STATUS:', response.statusCode);
      console.log('UPSTREAM CONTENT-TYPE:',
        response.headers['content-type'] || 'unknown'
      );

      if (response.statusCode === 451) {
        console.error('UPSTREAM HTTP 451');
        console.error('UPSTREAM BODY:', body);
      } else if (response.statusCode >= 400) {
        console.error(
          'UPSTREAM ERROR STATUS:',
          response.statusCode
        );
        console.error('UPSTREAM BODY:', body);
      } else {
        console.log('UPSTREAM REQUEST SUCCESS');
      }

      console.log('----------------------------------------');

      const contentType =
        response.headers['content-type'] || 'application/json';

      res.status(response.statusCode);
      res.set('Content-Type', contentType);
      res.send(body);
    }
  );
});

const PORT = process.env.PORT || 8080;

app.listen(PORT, () => {
  console.log('CORS Proxy running on port ' + PORT);
});