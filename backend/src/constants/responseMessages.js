const RESPONSE_MESSAGES = {
  // Auth Messages
  AUTH: {
    REGISTRATION_SUCCESS: 'User registered successfully',
    LOGIN_SUCCESS: 'Login successful',
    LOGOUT_SUCCESS: 'Logout successful',
    INVALID_CREDENTIALS: 'Invalid email or password',
    EMAIL_ALREADY_EXISTS: 'Email already registered',
    TOKEN_INVALID: 'Invalid or expired token',
    PASSWORD_RESET_SENT: 'Password reset link sent to your email',
    PASSWORD_RESET_SUCCESS: 'Password reset successful',
    ACCESS_DENIED: 'Access denied. Insufficient permissions',
    ACCOUNT_NOT_VERIFIED: 'Account not verified. Please check your email',
    VERIFICATION_SUCCESS: 'Account verified successfully',
  },
  
  // User Messages
  USER: {
    PROFILE_UPDATED: 'Profile updated successfully',
    USER_NOT_FOUND: 'User not found',
    USERS_FETCHED: 'Users fetched successfully',
    USER_DELETED: 'User deleted successfully',
    PROFILE_FETCHED: 'Profile fetched successfully',
  },
  
  // Medicine Messages
  MEDICINE: {
    CREATED: 'Medicine added successfully',
    UPDATED: 'Medicine updated successfully',
    DELETED: 'Medicine deleted successfully',
    FETCHED: 'Medicine fetched successfully',
    LIST_FETCHED: 'Medicines list fetched successfully',
    NOT_FOUND: 'Medicine not found',
    ALREADY_EXISTS: 'Medicine already exists in inventory',
    EXPIRY_ALERT_SENT: 'Expiry alert notification sent',
  },
  
  // Donation Messages
  DONATION: {
    CREATED: 'Donation request created successfully',
    UPDATED: 'Donation updated successfully',
    CANCELLED: 'Donation cancelled successfully',
    COMPLETED: 'Donation completed successfully',
    FETCHED: 'Donation fetched successfully',
    LIST_FETCHED: 'Donations list fetched successfully',
    NOT_FOUND: 'Donation not found',
    REQUEST_SENT: 'Donation request sent successfully',
    REQUEST_ACCEPTED: 'Donation request accepted',
    REQUEST_REJECTED: 'Donation request rejected',
  },
  
  // General Messages
  GENERAL: {
    SUCCESS: 'Operation completed successfully',
    ERROR: 'An error occurred',
    INVALID_REQUEST: 'Invalid request data',
    SERVER_ERROR: 'Internal server error',
    NOT_FOUND: 'Resource not found',
    VALIDATION_ERROR: 'Validation error',
    UNAUTHORIZED: 'Unauthorized access',
    FORBIDDEN: 'Access forbidden',
    TOO_MANY_REQUESTS: 'Too many requests. Please try again later',
    FILE_UPLOAD_SUCCESS: 'File uploaded successfully',
    FILE_UPLOAD_ERROR: 'Error uploading file',
  },
  
  // Notification Messages
  NOTIFICATION: {
    SENT: 'Notification sent successfully',
    FAILED: 'Failed to send notification',
    UPDATED: 'Notification settings updated',
  },
  
  // Location Messages
  LOCATION: {
    UPDATED: 'Location updated successfully',
    NEARBY_FETCHED: 'Nearby locations fetched successfully',
  },
};

module.exports = {
  RESPONSE_MESSAGES,
};