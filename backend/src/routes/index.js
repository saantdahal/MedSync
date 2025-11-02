const express = require('express');
const { HTTP_STATUS } = require('../constants/statusCodes');
const { formatResponse } = require('../utils/helper');
const config = require('../../config/env');

const router = express.Router();

/**
 * @route   GET /
 * @desc    Welcome route
 * @access  Public
 */
router.get('/', (req, res) => {
  res.status(HTTP_STATUS.OK).json(
    formatResponse(
      'success',
      'Welcome to MedSyncPlus API',
      {
        version: '1.0.0',
        environment: config.NODE_ENV,
        docs: '/api/docs',
        health: '/health',
      }
    )
  );
});

/**
 * @route   GET /api
 * @desc    API information
 * @access  Public
 */
router.get('/api', (req, res) => {
  res.status(HTTP_STATUS.OK).json(
    formatResponse(
      'success',
      'MedSyncPlus API v1.0.0',
      {
        endpoints: {
          auth: '/api/auth',
          medicines: '/api/medicines',
          donations: '/api/donations',
          users: '/api/users',
        },
        documentation: '/api/docs',
      }
    )
  );
});

module.exports = router;