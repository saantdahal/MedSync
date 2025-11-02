const USER_ROLES = {
  USER: 'user',
  DONOR: 'donor',
  HEALTH_POST: 'health_post',
  NGO: 'ngo',
  PHARMACY: 'pharmacy',
  ADMIN: 'admin',
};

const USER_STATUS = {
  ACTIVE: 'active',
  INACTIVE: 'inactive',
  SUSPENDED: 'suspended',
  PENDING_VERIFICATION: 'pending_verification',
};

const ACCOUNT_TYPES = {
  INDIVIDUAL: 'individual',
  ORGANIZATION: 'organization',
};

module.exports = {
  USER_ROLES,
  USER_STATUS,
  ACCOUNT_TYPES,
};