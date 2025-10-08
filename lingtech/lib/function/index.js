const functions = require("firebase-functions");
const admin = require("firebase-admin");
const nodemailer = require("nodemailer");
admin.initializeApp();

// Konfigurasi email (gunakan Gmail, SendGrid, dll.)
const transporter = nodemailer.createTransport({
  service: 'gmail',
  auth: {
    user: 'youremail@gmail.com',
    pass: 'mlps oolf eaoi hnwk'
  }
});

exports.kirimSaranEmail = functions.firestore
  .document('saran/{docId}')
  .onCreate((snap, context) => {
    const data = snap.data();
    const mailOptions = {
      from: 'Lingtech App <youremail@gmail.com>',
      to: 'dozukim@gmail.com',
      subject: 'Saran Baru dari Pengguna',
      text: `
        Nama: ${data.nama || '-'}
        Email: ${data.email || '-'}
        Saran:
        ${data.saran}
      `
    };

    return transporter.sendMail(mailOptions)
      .then(() => console.log('Email sent'))
      .catch(error => console.error('Email failed:', error));
  });
