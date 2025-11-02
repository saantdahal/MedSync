const { HTTP_STATUS } = require('../constants/statusCodes');
const { RESPONSE_MESSAGES } = require('../constants/responseMessages');
const { formatResponse } = require('../utils/helper');
const logger = require('../utils/logger');

const errorMiddleware = (err, req, res, next) => {
  let error = { ...err };
  error.message = err.message;

  // Log error
  logger.error('Error:', {
    message: err.message,
    stack: err.stack,
    url: req.originalUrl,
    method: req.method,
    ip: req.ip,
  });

  // Mongoose bad ObjectId
  if (err.name === 'CastError') {
    const message = 'Invalid ID format';
    error = {
      statusCode: HTTP_STATUS.BAD_REQUEST,
      message,
    };
  }

  // Mongoose duplicate key
  if (err.code === 11000) {
    const field = Object.keys(err.keyValue)[0];
    const message = `${field} already exists`;
    error = {
      statusCode: HTTP_STATUS.CONFLICT,
      message,
    };
  }

  // Mongoose validation error
  if (err.name === 'ValidationError') {
    const message = Object.values(err.errors).map(val => val.message).join(', ');
    error = {
      statusCode: HTTP_STATUS.UNPROCESSABLE_ENTITY,
      message,
    };
  }

  // JWT errors
  if (err.name === 'JsonWebTokenError') {
    error = {
      statusCode: HTTP_STATUS.UNAUTHORIZED,
      message: RESPONSE_MESSAGES.AUTH.TOKEN_INVALID,
    };
  }

  if (err.name === 'TokenExpiredError') {
    error = {
      statusCode: HTTP_STATUS.UNAUTHORIZED,
      message: RESPONSE_MESSAGES.AUTH.TOKEN_INVALID,
    };
  }

  // Multer errors
  if (err.code === 'LIMIT_FILE_SIZE') {
    error = {
      statusCode: HTTP_STATUS.BAD_REQUEST,
      message: 'File too large',
    };
  }

  res.status(error.statusCode || HTTP_STATUS.INTERNAL_SERVER_ERROR).json(
    formatResponse(
      'error',
      error.message || RESPONSE_MESSAGES.GENERAL.SERVER_ERROR
    )
  );
};

module.exports = errorMiddleware;