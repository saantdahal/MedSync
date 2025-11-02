const mongoose = require('mongoose');

const healthPostSchema = new mongoose.Schema({
  name: {
    type: String,
    required: true,
    trim: true
  },
  type: {
    type: String,
    enum: ['hospital', 'clinic', 'health_post', 'ngo', 'pharmacy'],
    required: true
  },
  location: {
    type: {
      type: String,
      enum: ['Point'],
      default: 'Point'
    },
    coordinates: {
      type: [Number],
      index: '2dsphere'
    }
  },
  address: String,
  phone: String,
  email: String
}, {
  timestamps: true
});

module.exports = mongoose.model('HealthPost', healthPostSchema);