const admin = require('firebase-admin');
const config = require('./env');
const logger = require('../src/utils/logger');

let firebaseApp = null;

const initializeFirebase = () => {
  try {
    // Skip Firebase initialization if credentials are not provided
    if (!config.FIREBASE_PROJECT_ID || !config.FIREBASE_CLIENT_EMAIL || !config.FIREBASE_PRIVATE_KEY) {
      logger.warn('Firebase credentials not provided. Skipping Firebase initialization.');
      return null;
    }

    if (!firebaseApp) {
      const serviceAccount = {
        type: "service_account",
        project_id: config.FIREBASE_PROJECT_ID,
        client_email: config.FIREBASE_CLIENT_EMAIL,
        private_key: config.FIREBASE_PRIVATE_KEY?.replace(/\\n/g, '\n'),
      };

      firebaseApp = admin.initializeApp({
        credential: admin.credential.cert(serviceAccount),
        projectId: config.FIREBASE_PROJECT_ID,
      });

      logger.info('Firebase initialized successfully');
    }
    return firebaseApp;
  } catch (error) {
    logger.error('Firebase initialization failed:', error.message);
    return null;
  }
};

const getFirebaseApp = () => {
  if (!firebaseApp) {
    return initializeFirebase();
  }
  return firebaseApp;
};

const sendNotification = async (token, title, body, data = {}) => {
  try {
    const app = getFirebaseApp();
    if (!app) {
      throw new Error('Firebase not initialized');
    }

    const message = {
      notification: {
        title,
        body,
      },
      data,
      token,
    };

    const response = await admin.messaging().send(message);
    logger.info('Notification sent successfully:', response);
    return response;
  } catch (error) {
    logger.error('Error sending notification:', error.message);
    throw error;
  }
};

const sendBulkNotification = async (tokens, title, body, data = {}) => {
  try {
    const app = getFirebaseApp();
    if (!app) {
      throw new Error('Firebase not initialized');
    }

    const message = {
      notification: {
        title,
        body,
      },
      data,
      tokens,
    };

    const response = await admin.messaging().sendMulticast(message);
    logger.info('Bulk notification sent:', response);
    return response;
  } catch (error) {
    logger.error('Error sending bulk notification:', error.message);
    throw error;
  }
};

module.exports = {
  initializeFirebase,
  getFirebaseApp,
  sendNotification,
  sendBulkNotification,
};