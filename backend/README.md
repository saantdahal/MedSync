# MedSync+ Backend API

<p align="center">
  <img src="https://drive.google.com/uc?export=view&id=1Y3EiQHGVRyEFqLbkUtNV4uOSnU_qxlpa" alt="MedSync+ Backend" width="200"/>
</p>

![Node.js](https://img.shields.io/badge/Node.js-43853D?style=for-the-badge&logo=node.js&logoColor=white)
![Express.js](https://img.shields.io/badge/Express.js-404D59?style=for-the-badge)
![MongoDB](https://img.shields.io/badge/MongoDB-4EA94B?style=for-the-badge&logo=mongodb&logoColor=white)
![JWT](https://img.shields.io/badge/JWT-black?style=for-the-badge&logo=JSON%20web%20tokens)

RESTful API backend for MedSync+ — Smart Medicine Inventory & Donation Platform. This Node.js/Express server provides secure endpoints for managing medicine inventory, facilitating donations, and connecting users within the healthcare community.

## 🚀 Features

- **Authentication & Authorization**: JWT-based auth with role-based access control
- **Medicine Management**: CRUD operations for medicine inventory
- **Donation System**: Create, manage, and fulfill medicine donation requests
- **User Profiles**: User registration, profiles, and organization management
- **Geolocation Services**: Location-based features for nearby pharmacies and donors
- **File Upload**: Image upload for medicines, receipts, and profile pictures
- **Push Notifications**: Firebase FCM integration for expiry alerts and notifications
- **Email Services**: Automated emails for welcome, alerts, and password reset
- **Security**: Rate limiting, CORS, helmet, input validation, and sanitization
- **Logging**: Comprehensive logging with Winston
- **API Documentation**: RESTful API design with proper status codes

## 🏗️ Architecture

This backend follows a **layered architecture** pattern:

```
├── Controllers     # Handle HTTP requests/responses
├── Services        # Business logic layer
├── Models          # Database schemas and models
├── Middlewares     # Authentication, validation, error handling
├── Routes          # API endpoint definitions
├── Utils           # Helper functions and utilities
├── Config          # Database, Firebase, environment configuration
└── Validations     # Request validation schemas
```

## 📁 Project Structure

```
backend/
├── bin/
│   └── www                      # Entry point
├── config/
│   ├── db.js                    # MongoDB connection
│   ├── env.js                   # Environment variables
│   └── firebase.js              # Firebase / FCM setup
├── src/
│   ├── app.js                   # Express app setup
│   ├── server.js                # Server initialization
│   ├── routes/
│   │   ├── index.js             # Base routes
│   │   ├── auth.routes.js       # Authentication routes
│   │   ├── medicine.routes.js   # Medicine CRUD routes
│   │   ├── donation.routes.js   # Donation routes
│   │   └── user.routes.js       # User profile routes
│   ├── controllers/
│   │   ├── auth.controller.js
│   │   ├── medicine.controller.js
│   │   ├── donation.controller.js
│   │   └── user.controller.js
│   ├── services/                # Business logic layer
│   │   ├── auth.service.js
│   │   ├── medicine.service.js
│   │   ├── donation.service.js
│   │   └── user.service.js
│   ├── models/                  # Mongoose models
│   │   ├── user.model.js
│   │   ├── medicine.model.js
│   │   ├── donation.model.js
│   │   └── healthPost.model.js
│   ├── middlewares/
│   │   ├── auth.middleware.js   # JWT verification
│   │   ├── error.middleware.js  # Error handling
│   │   └── validation.middleware.js # Request validation
│   ├── utils/
│   │   ├── logger.js
│   │   ├── email.js             # Nodemailer helper
│   │   ├── fileUpload.js        # Image upload handler
│   │   └── helper.js
│   ├── validations/             # Request validators
│   │   ├── auth.validation.js
│   │   ├── medicine.validation.js
│   │   └── donation.validation.js
│   └── constants/
│       ├── roles.js
│       ├── responseMessages.js
│       └── statusCodes.js
├── public/                      # Static files
├── logs/                        # Application logs
├── .env                         # Environment variables
├── .gitignore
├── package.json
└── README.md
```

## 🛠️ Tech Stack

### Core Technologies

- **Node.js**: JavaScript runtime environment
- **Express.js**: Web application framework
- **MongoDB**: NoSQL database with Mongoose ODM
- **JWT**: Authentication and authorization

### Key Dependencies

- **mongoose**: `^8.0.3` - MongoDB object modeling
- **bcryptjs**: `^2.4.3` - Password hashing
- **jsonwebtoken**: `^9.0.2` - JWT implementation
- **express-validator**: `^7.0.1` - Request validation
- **cors**: `^2.8.5` - Cross-Origin Resource Sharing
- **helmet**: `^7.1.0` - Security middleware
- **morgan**: `^1.10.0` - HTTP request logger
- **winston**: `^3.11.0` - Application logging
- **dotenv**: `^16.3.1` - Environment variables
- **compression**: `^1.7.4` - Response compression
- **express-rate-limit**: `^7.1.5` - Rate limiting

### File Upload & Storage

- **multer**: `^1.4.5-lts.1` - File upload middleware
- **cloudinary**: `^1.41.3` - Cloud image storage

### Communication Services

- **nodemailer**: `^6.9.7` - Email service
- **firebase-admin**: `^12.0.0` - Push notifications

### Development Tools

- **nodemon**: `^3.0.2` - Development server
- **jest**: `^29.7.0` - Testing framework
- **eslint**: `^8.56.0` - Code linting
- **supertest**: `^6.3.3` - API testing

## 🚀 Getting Started

### Prerequisites

- **Node.js** (v16.0.0 or higher) - [Download Node.js](https://nodejs.org/)
- **MongoDB** - [MongoDB Atlas](https://www.mongodb.com/atlas) or local installation
- **npm** (v8.0.0 or higher)

### Installation

1. **Clone the repository**

   ```bash
   git clone https://github.com/saantdahal/MedSyncPlus.git
   cd MedSyncPlus/backend
   ```

2. **Install dependencies**

   ```bash
   npm install
   ```

3. **Environment Configuration**

   Create a `.env` file in the root directory:

   ```env
   # Environment
   NODE_ENV=development
   PORT=3000

   # Database
   MONGODB_URI=mongodb://localhost:27017/medsyncplus
   # Or for MongoDB Atlas:
   # MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/medsyncplus

   # JWT Configuration
   JWT_SECRET=your_super_secret_jwt_key_change_this_in_production
   JWT_EXPIRE=24h

   # Firebase (for push notifications)
   FIREBASE_PROJECT_ID=your-firebase-project-id
   FIREBASE_CLIENT_EMAIL=firebase-adminsdk-xxxxx@your-project.iam.gserviceaccount.com
   FIREBASE_PRIVATE_KEY="-----BEGIN PRIVATE KEY-----\nYour-Private-Key-Here\n-----END PRIVATE KEY-----"

   # Email Configuration (Gmail SMTP)
   SMTP_HOST=smtp.gmail.com
   SMTP_PORT=587
   SMTP_USER=your-email@gmail.com
   SMTP_PASS=your-app-password

   # Cloudinary (for image storage)
   CLOUDINARY_CLOUD_NAME=your-cloud-name
   CLOUDINARY_API_KEY=your-api-key
   CLOUDINARY_API_SECRET=your-api-secret

   # Google Maps API
   GOOGLE_MAPS_API_KEY=your-google-maps-api-key

   # Rate Limiting
   RATE_LIMIT_WINDOW=900000
   RATE_LIMIT_MAX=100

   # Frontend URL
   FRONTEND_URL=http://localhost:3001
   ```

4. **Database Setup**

   Make sure MongoDB is running and accessible via your `MONGODB_URI`.

5. **Start the server**

   **Development mode:**

   ```bash
   npm run dev
   ```

   **Production mode:**

   ```bash
   npm start
   ```

### Verification

Test if the server is running:

```bash
curl http://localhost:3000/health
```

Expected response:

```json
{
  "status": "success",
  "message": "MedSyncPlus API is running",
  "timestamp": "2025-11-02T14:30:00.000Z",
  "environment": "development"
}
```

## 📚 API Endpoints

### Authentication

- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - User login
- `POST /api/auth/logout` - User logout
- `POST /api/auth/forgot-password` - Request password reset
- `POST /api/auth/reset-password` - Reset password

### Users

- `GET /api/users/profile` - Get user profile
- `PUT /api/users/profile` - Update user profile
- `GET /api/users/leaderboard` - Get donation leaderboard
- `GET /api/users/nearby` - Get nearby users/organizations

### Medicines

- `GET /api/medicines` - Get user's medicines
- `POST /api/medicines` - Add new medicine
- `GET /api/medicines/:id` - Get medicine by ID
- `PUT /api/medicines/:id` - Update medicine
- `DELETE /api/medicines/:id` - Delete medicine

### Donations

- `GET /api/donations` - Get donations
- `POST /api/donations` - Create donation
- `GET /api/donations/:id` - Get donation by ID
- `PUT /api/donations/:id` - Update donation
- `POST /api/donations/:id/request` - Request donation

### General

- `GET /` - Welcome message
- `GET /health` - Health check
- `GET /api` - API information

## 🔐 Authentication

The API uses **JWT (JSON Web Tokens)** for authentication:

1. **Register/Login** to receive a JWT token
2. **Include the token** in the Authorization header:
   ```
   Authorization: Bearer <your_jwt_token>
   ```
3. **Protected routes** require valid authentication

### User Roles

- `user` - Regular user (default)
- `donor` - Medicine donor
- `health_post` - Health post organization
- `ngo` - NGO organization
- `pharmacy` - Pharmacy
- `admin` - System administrator

## 📄 Request/Response Format

### Standard Response Format

```json
{
  "status": "success|error",
  "message": "Descriptive message",
  "data": {}, // Optional: Response data
  "meta": {} // Optional: Pagination, etc.
}
```

### Error Response

```json
{
  "status": "error",
  "message": "Error description",
  "data": {
    "errors": [] // Validation errors if any
  }
}
```

### HTTP Status Codes

- `200` - Success
- `201` - Created
- `400` - Bad Request
- `401` - Unauthorized
- `403` - Forbidden
- `404` - Not Found
- `422` - Validation Error
- `429` - Too Many Requests
- `500` - Internal Server Error

## 🛡️ Security Features

- **Rate Limiting**: Prevents API abuse
- **CORS**: Configurable cross-origin requests
- **Helmet**: Security headers
- **Input Validation**: Request body validation
- **SQL Injection Prevention**: Mongoose ODM protection
- **Password Hashing**: bcrypt with salt rounds
- **JWT Security**: Secure token generation
- **Environment Variables**: Sensitive data protection

## 📊 Logging

The application uses **Winston** for logging:

- **Console Logging**: Development environment
- **File Logging**: Production environment
  - `logs/error.log` - Error logs
  - `logs/combined.log` - All logs
  - `logs/exceptions.log` - Uncaught exceptions
  - `logs/rejections.log` - Unhandled promise rejections

Log levels: `error`, `warn`, `info`, `debug`

## 🧪 Testing

```bash
# Run all tests
npm test

# Run tests with coverage
npm test -- --coverage

# Run specific test file
npm test -- auth.test.js
```

## 🔧 Development

### Code Quality

```bash
# Lint code
npm run lint

# Fix linting issues
npm run lint:fix
```

### Environment Setup

1. Copy `.env.example` to `.env`
2. Fill in your configuration values
3. Ensure MongoDB is running
4. Start development server: `npm run dev`

## 🚀 Deployment

### Production Checklist

- [ ] Set `NODE_ENV=production`
- [ ] Use production MongoDB URI
- [ ] Set strong JWT secret
- [ ] Configure proper CORS origins
- [ ] Set up SSL/HTTPS
- [ ] Configure environment variables
- [ ] Set up monitoring and logging
- [ ] Configure backup strategy

### Environment Variables for Production

```env
NODE_ENV=production
PORT=3000
MONGODB_URI=your_production_mongodb_uri
JWT_SECRET=your_very_secure_jwt_secret
# ... other production configurations
```

## 🐛 Troubleshooting

### Common Issues

1. **Database Connection Failed**

   ```bash
   # Check MongoDB connection string
   # Ensure MongoDB is running
   # Verify network access for MongoDB Atlas
   ```

2. **JWT Token Invalid**

   ```bash
   # Check JWT_SECRET in .env
   # Verify token expiration
   # Ensure proper Authorization header format
   ```

3. **File Upload Issues**

   ```bash
   # Check Cloudinary credentials
   # Verify file size limits
   # Check file format restrictions
   ```

4. **Email Not Sending**
   ```bash
   # Verify SMTP credentials
   # Check Gmail app password setup
   # Ensure less secure apps enabled (if using Gmail)
   ```

### Debug Mode

```bash
# Enable debug logging
DEBUG=* npm run dev

# Enable specific debug namespaces
DEBUG=app:* npm run dev
```

## 📈 Performance

- **Compression**: Gzip compression enabled
- **Database Indexing**: Optimized MongoDB queries
- **Caching**: Redis integration ready
- **Rate Limiting**: Prevents abuse
- **File Optimization**: Cloudinary image optimization

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Development Guidelines

- Follow ESLint configuration
- Write tests for new features
- Update documentation
- Use conventional commit messages
- Ensure all tests pass

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](../LICENSE) file for details.

## 📧 Support

**Santosh Dahal**

- Email: dev@santoshdahal.info.np
- GitHub: [@saantdahal](https://github.com/saantdahal)

For bug reports and feature requests, please use [GitHub Issues](https://github.com/saantdahal/MedSyncPlus/issues).

---

Made with ❤️ for healthcare accessibility
