const nodemailer = require('nodemailer');
const config = require('../../config/env');
const logger = require('./logger');

// Create reusable transporter object
const createTransporter = () => {
  return nodemailer.createTransporter({
    host: config.SMTP_HOST,
    port: config.SMTP_PORT,
    secure: config.SMTP_PORT === 465, // true for 465, false for other ports
    auth: {
      user: config.SMTP_USER,
      pass: config.SMTP_PASS,
    },
  });
};

/**
 * Send email
 * @param {Object} options - Email options
 * @param {string} options.to - Recipient email
 * @param {string} options.subject - Email subject
 * @param {string} options.text - Plain text content
 * @param {string} options.html - HTML content
 */
const sendEmail = async (options) => {
  try {
    const transporter = createTransporter();
    
    const mailOptions = {
      from: `"MedSyncPlus" <${config.SMTP_USER}>`,
      to: options.to,
      subject: options.subject,
      text: options.text,
      html: options.html,
    };

    const info = await transporter.sendMail(mailOptions);
    logger.info('Email sent successfully:', info.messageId);
    return info;
  } catch (error) {
    logger.error('Error sending email:', error.message);
    throw error;
  }
};

/**
 * Send welcome email to new user
 */
const sendWelcomeEmail = async (userEmail, userName) => {
  const subject = 'Welcome to MedSyncPlus!';
  const html = `
    <div style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto;">
      <h2 style="color: #2196F3;">Welcome to MedSyncPlus, ${userName}!</h2>
      <p>Thank you for joining our community of healthcare advocates.</p>
      <p>With MedSyncPlus, you can:</p>
      <ul>
        <li>📋 Manage your medicine inventory</li>
        <li>⏰ Get expiry date reminders</li>
        <li>🤝 Donate medicines to those in need</li>
        <li>🗺️ Find nearby pharmacies and health posts</li>
      </ul>
      <p>Start by adding your first medicine to your inventory!</p>
      <p>Best regards,<br>The MedSyncPlus Team</p>
    </div>
  `;
  
  await sendEmail({
    to: userEmail,
    subject,
    html,
  });
};

/**
 * Send medicine expiry alert email
 */
const sendExpiryAlertEmail = async (userEmail, userName, medicines) => {
  const subject = 'Medicine Expiry Alert - MedSyncPlus';
  const medicineList = medicines.map(med => 
    `<li><strong>${med.name}</strong> - Expires: ${med.expiryDate}</li>`
  ).join('');
  
  const html = `
    <div style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto;">
      <h2 style="color: #FF9800;">Medicine Expiry Alert</h2>
      <p>Hello ${userName},</p>
      <p>The following medicines in your inventory are expiring soon:</p>
      <ul style="color: #d32f2f;">
        ${medicineList}
      </ul>
      <p>Consider donating them if they're still unused, or consult with your healthcare provider.</p>
      <p>Best regards,<br>The MedSyncPlus Team</p>
    </div>
  `;
  
  await sendEmail({
    to: userEmail,
    subject,
    html,
  });
};

/**
 * Send password reset email
 */
const sendPasswordResetEmail = async (userEmail, resetToken) => {
  const subject = 'Password Reset - MedSyncPlus';
  const resetUrl = `${process.env.FRONTEND_URL}/reset-password?token=${resetToken}`;
  
  const html = `
    <div style="font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto;">
      <h2 style="color: #2196F3;">Password Reset Request</h2>
      <p>You requested a password reset for your MedSyncPlus account.</p>
      <p>Click the link below to reset your password:</p>
      <a href="${resetUrl}" style="display: inline-block; padding: 12px 24px; background-color: #2196F3; color: white; text-decoration: none; border-radius: 5px;">
        Reset Password
      </a>
      <p>This link will expire in 1 hour.</p>
      <p>If you didn't request this reset, please ignore this email.</p>
      <p>Best regards,<br>The MedSyncPlus Team</p>
    </div>
  `;
  
  await sendEmail({
    to: userEmail,
    subject,
    html,
  });
};

module.exports = {
  sendEmail,
  sendWelcomeEmail,
  sendExpiryAlertEmail,
  sendPasswordResetEmail,
};