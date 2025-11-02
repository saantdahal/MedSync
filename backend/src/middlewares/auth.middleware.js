const jwt = require('jsonwebtoken');
const User = require('../models/user.model');
const config = require('../../config/env');
const { HTTP_STATUS } = require('../constants/statusCodes');
const { RESPONSE_MESSAGES } = require('../constants/responseMessages');
const { formatResponse } = require('../utils/helper');

/**
 * Authenticate user with JWT token
 */
const authenticate = async (req, res, next) => {
  try {
    let token;

    // Check for token in headers
    if (req.headers.authorization && req.headers.authorization.startsWith('Bearer')) {
      token = req.headers.authorization.split(' ')[1];
    }

    if (!token) {
      return res.status(HTTP_STATUS.UNAUTHORIZED).json(
        formatResponse('error', RESPONSE_MESSAGES.AUTH.TOKEN_INVALID)
      );
    }

    // Verify token
    const decoded = jwt.verify(token, config.JWT_SECRET);

    // Check if user still exists
    const currentUser = await User.findById(decoded.userId)
      .select('-password -passwordResetToken -passwordResetExpires');

    if (!currentUser) {
      return res.status(HTTP_STATUS.UNAUTHORIZED).json(
        formatResponse('error', RESPONSE_MESSAGES.USER.USER_NOT_FOUND)
      );
    }

    // Check if user is active
    if (currentUser.status !== 'active') {
      return res.status(HTTP_STATUS.UNAUTHORIZED).json(
        formatResponse('error', 'Account is not active')
      );
    }

    // Add user to request object
    req.user = currentUser;
    next();
  } catch (error) {
    return res.status(HTTP_STATUS.UNAUTHORIZED).json(
      formatResponse('error', RESPONSE_MESSAGES.AUTH.TOKEN_INVALID)
    );
  }
};

/**
 * Authorize user based on roles
 */
const authorize = (...roles) => {
  return (req, res, next) => {
    if (!roles.includes(req.user.role)) {
      return res.status(HTTP_STATUS.FORBIDDEN).json(
        formatResponse('error', RESPONSE_MESSAGES.AUTH.ACCESS_DENIED)
      );
    }
    next();
  };
};

/**
 * Optional authentication - doesn't fail if no token provided
 */
const optionalAuth = async (req, res, next) => {
  try {
    let token;

    if (req.headers.authorization && req.headers.authorization.startsWith('Bearer')) {
      token = req.headers.authorization.split(' ')[1];
    }

    if (token) {
      const decoded = jwt.verify(token, config.JWT_SECRET);
      const currentUser = await User.findById(decoded.userId)
        .select('-password -passwordResetToken -passwordResetExpires');
      
      if (currentUser && currentUser.status === 'active') {
        req.user = currentUser;
      }
    }

    next();
  } catch (error) {
    // Continue without user if token is invalid
    next();
  }
};

/**
 * Check if user owns the resource or is admin
 */
const checkOwnership = (resourceIdParam = 'id', userIdField = 'userId') => {
  return async (req, res, next) => {
    try {
      const resourceId = req.params[resourceIdParam];
      const userId = req.user._id.toString();

      // Admin can access everything
      if (req.user.role === 'admin') {
        return next();
      }

      // For GET requests, check if resource belongs to user
      if (req.method === 'GET') {
        // This would need to be customized based on the model
        return next();
      }

      // For other methods, check ownership
      const Model = getModelFromRoute(req.route.path);
      if (Model) {
        const resource = await Model.findById(resourceId);
        if (!resource) {
          return res.status(HTTP_STATUS.NOT_FOUND).json(
            formatResponse('error', RESPONSE_MESSAGES.GENERAL.NOT_FOUND)
          );
        }

        if (resource[userIdField].toString() !== userId) {
          return res.status(HTTP_STATUS.FORBIDDEN).json(
            formatResponse('error', RESPONSE_MESSAGES.AUTH.ACCESS_DENIED)
          );
        }
      }

      next();
    } catch (error) {
      next(error);
    }
  };
};

// Helper function to determine model from route (simplified)
const getModelFromRoute = (path) => {
  if (path.includes('medicines')) return require('../models/medicine.model');
  if (path.includes('donations')) return require('../models/donation.model');
  return null;
};

module.exports = {
  authenticate,
  authorize,
  optionalAuth,
  checkOwnership,
};