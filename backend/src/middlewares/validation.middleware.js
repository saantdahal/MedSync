const { validationResult } = require('express-validator');
const { HTTP_STATUS } = require('../constants/statusCodes');
const { RESPONSE_MESSAGES } = require('../constants/responseMessages');
const { formatResponse } = require('../utils/helper');

/**
 * Handle validation results
 */
const handleValidationErrors = (req, res, next) => {
  const errors = validationResult(req);
  
  if (!errors.isEmpty()) {
    const errorMessages = errors.array().map(error => ({
      field: error.param,
      message: error.msg,
      value: error.value
    }));

    return res.status(HTTP_STATUS.UNPROCESSABLE_ENTITY).json(
      formatResponse(
        'error',
        RESPONSE_MESSAGES.GENERAL.VALIDATION_ERROR,
        { errors: errorMessages }
      )
    );
  }
  
  next();
};

/**
 * Validate request body fields
 */
const validateFields = (requiredFields) => {
  return (req, res, next) => {
    const missingFields = [];
    
    requiredFields.forEach(field => {
      if (!req.body.hasOwnProperty(field) || req.body[field] === undefined || req.body[field] === '') {
        missingFields.push(field);
      }
    });
    
    if (missingFields.length > 0) {
      return res.status(HTTP_STATUS.BAD_REQUEST).json(
        formatResponse(
          'error',
          `Missing required fields: ${missingFields.join(', ')}`
        )
      );
    }
    
    next();
  };
};

/**
 * Sanitize request body
 */
const sanitizeBody = (req, res, next) => {
  const sanitize = (obj) => {
    for (let key in obj) {
      if (typeof obj[key] === 'string') {
        obj[key] = obj[key].trim();
        // Remove potential XSS
        obj[key] = obj[key].replace(/<script\b[^<]*(?:(?!<\/script>)<[^<]*)*<\/script>/gi, '');
      } else if (typeof obj[key] === 'object' && obj[key] !== null) {
        sanitize(obj[key]);
      }
    }
  };
  
  if (req.body && typeof req.body === 'object') {
    sanitize(req.body);
  }
  
  next();
};

/**
 * Validate pagination parameters
 */
const validatePagination = (req, res, next) => {
  const page = parseInt(req.query.page, 10);
  const limit = parseInt(req.query.limit, 10);
  
  // Set defaults
  req.query.page = page && page > 0 ? page : 1;
  req.query.limit = limit && limit > 0 && limit <= 100 ? limit : 10;
  
  next();
};

/**
 * Validate ObjectId parameter
 */
const validateObjectId = (paramName = 'id') => {
  return (req, res, next) => {
    const mongoose = require('mongoose');
    const id = req.params[paramName];
    
    if (!mongoose.Types.ObjectId.isValid(id)) {
      return res.status(HTTP_STATUS.BAD_REQUEST).json(
        formatResponse('error', `Invalid ${paramName} format`)
      );
    }
    
    next();
  };
};

module.exports = {
  handleValidationErrors,
  validateFields,
  sanitizeBody,
  validatePagination,
  validateObjectId,
};