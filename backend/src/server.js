const http = require('http');
const app = require('./app');
const connectDB = require('../config/db');
const config = require('../config/env');
const logger = require('./utils/logger');

// Connect to database
connectDB();

// Create HTTP server
const server = http.createServer(app);

// Handle server startup
const PORT = config.PORT;

server.listen(PORT, () => {
  logger.info(`🚀 MedSyncPlus server running on port ${PORT}`);
  logger.info(`📱 Environment: ${config.NODE_ENV}`);
  logger.info(`🔗 Health check: http://localhost:${PORT}/health`);
});

// Graceful shutdown
const gracefulShutdown = (signal) => {
  logger.info(`📡 ${signal} received. Shutting down gracefully...`);
  
  server.close(() => {
    logger.info('🔒 HTTP server closed.');
    
    // Close database connection
    const mongoose = require('mongoose');
    mongoose.connection.close(() => {
      logger.info('💾 Database connection closed.');
      process.exit(0);
    });
  });
  
  // Force close after 10 seconds
  setTimeout(() => {
    logger.error('⚠️  Could not close connections in time, forcefully shutting down');
    process.exit(1);
  }, 10000);
};

// Listen for termination signals
process.on('SIGTERM', () => gracefulShutdown('SIGTERM'));
process.on('SIGINT', () => gracefulShutdown('SIGINT'));

// Handle unhandled promise rejections
process.on('unhandledRejection', (err) => {
  logger.error('💥 Unhandled Promise Rejection:', err.message);
  gracefulShutdown('Unhandled Promise Rejection');
});

// Handle uncaught exceptions
process.on('uncaughtException', (err) => {
  logger.error('💥 Uncaught Exception:', err.message);
  gracefulShutdown('Uncaught Exception');
});

module.exports = server;