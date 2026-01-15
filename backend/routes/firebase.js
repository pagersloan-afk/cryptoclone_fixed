const admin = require('firebase-admin');
const serviceAccount = require('../../igeg-vault-firebase-adminsdk-fbsvc-0b726b84d7.json');

if (!admin.apps.length) {
  admin.initializeApp({
    credential: admin.credential.cert(serviceAccount),
  });
  console.log('✅ Firebase Admin initialized');
}

const db = admin.firestore();
module.exports = db;
