const nodemailer = require("nodemailer");

const transporter = nodemailer.createTransport({
  host: process.env.SMTP_HOST,
  port: process.env.SMTP_PORT,
  secure: false,
  auth: {
    user: process.env.SMTP_USER,
    pass: process.env.SMTP_PASS,
  },
});

async function sendVerificationEmail(toEmail, token) {
  const verificationLink = `${process.env.BASE_URL}/api/auth/verifikasi-email?token=${token}`;

  const mailOptions = {
    from: `"CHILL Movie App" <${process.env.SMTP_USER}>`,
    to: toEmail,
    subject: "Verifikasi Akun CHILL Movie App",
    html: `
      <div style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto;">
        <h2>Verifikasi Akun CHILL Movie App</h2>
        <p>Terima kasih telah mendaftar di CHILL Movie App. Silakan klik link di bawah ini untuk memverifikasi akun Anda:</p>
        <p><a href="${verificationLink}" style="display: inline-block; padding: 12px 24px; background-color: #e50914; color: #ffffff; text-decoration: none; border-radius: 4px;">Verifikasi Email Saya</a></p>
        <p>Atau salin link berikut ke browser Anda:</p>
        <p>${verificationLink}</p>
        <p>Jika Anda tidak melakukan pendaftaran ini, abaikan email ini.</p>
      </div>
    `,
  };

  try {
    const info = await transporter.sendMail(mailOptions);
    console.log("=== MAIL SERVICE INFO ===", info.messageId);
    return info;
  } catch (error) {
    console.error("=== MAIL SERVICE SEND ERROR ===", {
      smtpHost: process.env.SMTP_HOST,
      smtpPort: process.env.SMTP_PORT,
      smtpUser: process.env.SMTP_USER,
      errorMessage: error.message,
      errorCode: error.code,
      responseCode: error.responseCode,
    });
    throw error;
  }
}

module.exports = { sendVerificationEmail };
