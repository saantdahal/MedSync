# MedSync+ — Smart Medicine Inventory & Donation Platform

<p align="center">
  <img src="https://drive.google.com/uc?export=view&id=1Y3EiQHGVRyEFqLbkUtNV4uOSnU_qxlpa" alt="MedSync+ Logo" width="200"/>
</p>

![Admin](https://img.shields.io/badge/admin-Next.js-black.svg)
![Mobile](https://img.shields.io/badge/mobile-Flutter-blue.svg)
![Backend](https://img.shields.io/badge/backend-Node.js-green.svg)
![Database](https://img.shields.io/badge/database-MongoDB-brightgreen.svg)
![License](https://img.shields.io/badge/license-MIT-blueviolet.svg)

MedSync+ is a comprehensive healthcare platform designed to tackle medicine wastage and improve accessibility. It consists of three main components: a web admin dashboard, a mobile app for users, and a robust backend API.

## 🧠 The Problem

Millions of medicines expire unused in households, contributing to significant waste. Simultaneously, many individuals and communities struggle to access basic and essential medications. The lack of a centralized system to track medicine expiry, facilitate donations, and locate available medicines creates a major gap in healthcare accessibility.

## ✨ Our Solution

MedSync+ bridges this gap by providing an all-in-one platform for:

- **Smart Inventory Management**: Easily track your medicines with expiry alerts.
- **Seamless Donations**: Connect with local health posts and NGOs to donate unexpired medicines before they go to waste.
- **Community Pharmacy Locator**: Find nearby pharmacies with specific medicines in stock.
- **Admin Oversight**: Comprehensive dashboard for managing users, donations, and platform statistics.

## 🎯 Key Features

### Mobile App (Flutter)

- **Barcode Scanning**: Quickly add medicines to your inventory by scanning their barcodes.
- **Expiry Alerts**: Receive push notifications to remind you of approaching expiry dates.
- **Donation System**: A user-friendly interface to donate medicines to verified receivers.
- **Google Maps Integration**: Visualize nearby health posts, donors, and pharmacies.
- **Smart Recommendations**: Get suggestions for alternative medicines with the same composition.
- **Community & Reputation**: A rating and review system to build trust within the community.

### Admin Dashboard (Next.js)

- **Dashboard Analytics**: Overview of system metrics, user stats, and donation trends.
- **User Management**: View, edit, and manage user accounts and roles.
- **Medicine Inventory**: Monitor and manage medicine stock across health posts.
- **Donation Management**: Review and approve donation requests.
- **Health Post Administration**: Manage health post locations and details.
- **Reports & Analytics**: Generate reports on donations, inventory, and user activity.

### Backend API (Node.js)

- **RESTful API**: Comprehensive endpoints for all platform operations.
- **Authentication & Authorization**: JWT-based auth with role-based access control.
- **Real-time Notifications**: Firebase Cloud Messaging integration.
- **File Upload**: Image storage for medicines and profiles.
- **Security**: Rate limiting, CORS, input validation, and encryption.

## 🏗️ Tech Stack

| Component           | Technology                                          |
| ------------------- | --------------------------------------------------- |
| **Admin Dashboard** | Next.js 16 + React 19 + TypeScript + Tailwind CSS   |
| **Mobile App**      | Flutter + Dart + BLoC Pattern                       |
| **Backend API**     | Node.js + Express.js + MongoDB + Mongoose           |
| **Authentication**  | JWT (JSON Web Tokens) + bcrypt                      |
| **Maps**            | Google Maps API                                     |
| **Notifications**   | Firebase Cloud Messaging (FCM)                      |
| **Image Storage**   | Cloudinary                                          |
| **Scheduled Jobs**  | Node-cron                                           |
| **Hosting**         | Vercel (Admin), Firebase (Mobile), Render (Backend) |

## 📐 System Architecture

```
[Admin Dashboard] <--> [Express API] <--> [MongoDB]
[Mobile App] ------>     |      ------>     |
                         |                   +-----> [Firebase Cloud Messaging]
                         |
                         +-----------------------> [Google Maps API]
                                                     [Cloudinary Storage]
```

## 🚀 Getting Started

Follow these instructions to get a copy of the project up and running on your local machine for development and testing purposes.

### Prerequisites

- [Node.js and npm](https://nodejs.org/) (v18.17+)
- [Flutter SDK](https://flutter.dev/docs/get-started/install)
- [MongoDB](https://www.mongodb.com/docs/manual/installation/)
- [Git](https://git-scm.com/downloads)

### Installation

1. **Clone the repository**

```bash
git clone https://github.com/saantdahal/MedSyncPlus.git
cd MedSyncPlus
```

2. **Backend Setup**

```bash
cd backend
npm install
```

Create a `.env` file in the backend directory:

```env
NODE_ENV=development
PORT=5000
MONGODB_URI=mongodb://localhost:27017/medsyncplus
JWT_SECRET=your_super_secret_jwt_key_change_this_in_production
```

Start the backend server:

```bash
npm run dev
```

3. **Admin Dashboard Setup**

```bash
cd ../admin
npm install
```

Create a `.env.local` file:

```env
NEXT_PUBLIC_API_URL=http://localhost:5000
```

Start the admin dashboard:

```bash
npm run dev
```

4. **Mobile App Setup**

```bash
cd ../mobile
flutter pub get
```

Run the Flutter application:

```bash
flutter run
```

## 📖 Usage

After setting up the project:

### For Users (Mobile App)

- Register a new user account or log in.
- Use the barcode scanner to add medicines to your personal inventory.
- Set expiry reminders for your medicines.
- Explore the map to find nearby pharmacies or donation centers.
- Initiate a donation for medicines that are approaching their expiry date.

### For Administrators (Web Dashboard)

- Access the admin panel at `http://localhost:3000`
- Monitor system analytics and user statistics
- Manage user accounts and permissions
- Review and approve donation requests
- Generate reports and analytics

## 📁 Project Structure

```
MedSyncPlus/
├── admin/                 # Next.js Admin Dashboard
│   ├── src/
│   │   ├── app/          # App Router pages
│   │   ├── components/   # Reusable components
│   │   └── ...
│   ├── package.json
│   └── README.md
├── backend/               # Node.js API Server
│   ├── src/
│   │   ├── controllers/  # Route handlers
│   │   ├── models/       # Database schemas
│   │   ├── routes/       # API routes
│   │   └── ...
│   ├── package.json
│   └── README.md
├── mobile/                # Flutter Mobile App
│   ├── lib/
│   │   ├── app.dart      # App entry point
│   │   ├── core/         # Core functionality
│   │   ├── features/     # Feature modules
│   │   └── ...
│   ├── pubspec.yaml
│   └── README.md
└── README.md             # This file
```

## 🔮 Future Scope

We have an ambitious roadmap for MedSync+. Future enhancements include:

- **AI-powered OCR**: To scan expiry dates directly from medicine labels.
- **Voice-based Search**: For hands-free medicine lookups.
- **Offline Functionality**: To access your medicine list without an internet connection.
- **Integration with Pharmacy Databases**: To provide real-time stock information.
- **Expansion to Blood Donation**: Broadening the platform's scope to include blood donation tracking.
- **IoT Integration**: Smart medicine cabinets with automatic inventory tracking.

## 🤝 Contributing

Contributions are what make the open-source community such an amazing place to learn, inspire, and create. Any contributions you make are greatly appreciated.

If you have a suggestion that would make this better, please fork the repo and create a pull request. You can also simply open an issue with the tag "enhancement".

1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## � License

Distributed under the MIT License. See `LICENSE` for more information.

```
MIT License

Copyright (c) 2025 Santosh Dahal

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

## 📧 Contact

Santosh Dahal - dev@santoshdahal.info.np

Project Link: [https://github.com/saantdahal/MedSyncPlus](https://github.com/saantdahal/MedSyncPlus)

The application uses a robust client-server model to ensure a seamless and scalable experience.

```
[Admin Dashboard] <--> [Express API] <--> [MongoDB]
[Mobile App] ------>     |      ------>     |
                         |                   +-----> [Firebase Cloud Messaging]
                         |
                         +-----------------------> [Google Maps API]
                                                     [Cloudinary Storage]
```

## 🚀 Getting Started

Follow these instructions to get a copy of the project up and running on your local machine for development and testing purposes.

### Prerequisites

- [Node.js and npm](https://nodejs.org/) (v18.17+)
- [Flutter SDK](https://flutter.dev/docs/get-started/install)
- [MongoDB](https://www.mongodb.com/docs/manual/installation/)
- [Git](https://git-scm.com/downloads)

### Installation

1. **Clone the repository**

```bash
git clone https://github.com/saantdahal/MedSyncPlus.git
cd MedSyncPlus
```

2. **Backend Setup**

```bash
cd backend
npm install
```

Create a `.env` file in the backend directory:

```env
NODE_ENV=development
PORT=5000
MONGODB_URI=mongodb://localhost:27017/medsyncplus
JWT_SECRET=your_super_secret_jwt_key_change_this_in_production
```

Start the backend server:

```bash
npm run dev
```

3. **Admin Dashboard Setup**

```bash
cd ../admin
npm install
```

Create a `.env.local` file:

```env
NEXT_PUBLIC_API_URL=http://localhost:5000
```

Start the admin dashboard:

```bash
npm run dev
```

4. **Mobile App Setup**

```bash
cd ../mobile
flutter pub get
```

Run the Flutter application:

```bash
flutter run
```

## 📖 Usage

After setting up the project:

### For Users (Mobile App)

- Register a new user account or log in.
- Use the barcode scanner to add medicines to your personal inventory.
- Set expiry reminders for your medicines.
- Explore the map to find nearby pharmacies or donation centers.
- Initiate a donation for medicines that are approaching their expiry date.

### For Administrators (Web Dashboard)

- Access the admin panel at `http://localhost:3000`
- Monitor system analytics and user statistics
- Manage user accounts and permissions
- Review and approve donation requests
- Generate reports and analytics

## 📁 Project Structure

```
MedSyncPlus/
├── admin/                 # Next.js Admin Dashboard
│   ├── src/
│   │   ├── app/          # App Router pages
│   │   ├── components/   # Reusable components
│   │   └── ...
│   ├── package.json
│   └── README.md
├── backend/               # Node.js API Server
│   ├── src/
│   │   ├── controllers/  # Route handlers
│   │   ├── models/       # Database schemas
│   │   ├── routes/       # API routes
│   │   └── ...
│   ├── package.json
│   └── README.md
├── mobile/                # Flutter Mobile App
│   ├── lib/
│   │   ├── app.dart      # App entry point
│   │   ├── core/         # Core functionality
│   │   ├── features/     # Feature modules
│   │   └── ...
│   ├── pubspec.yaml
│   └── README.md
└── README.md             # This file
```

```
[Flutter App] <--> [Express API] <--> [MongoDB]
      |                 |
      |                 +-----> [Firebase Cloud Messaging]
      |
      +-----------------------> [Google Maps API]
```

## 🚀 Getting Started

Follow these instructions to get a copy of the project up and running on your local machine for development and testing purposes.

### Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install)
- [Node.js and npm](https://nodejs.org/)
- [MongoDB](https://www.mongodb.com/docs/manual/installation/)
- [Git](https://git-scm.com/downloads)

### Installation

1. **Clone the repository**

```bash
https://github.com/saantdahal/MedSyncPlus.git
cd MedSyncPlus
```

2. **Backend Setup**

```bash
cd backend
npm install
```

Create a `.env` file in the backend directory and add the necessary environment variables:

```env
PORT=3000
MONGO_URI=your_mongodb_connection_string
JWT_SECRET=your_jwt_secret
```

Start the backend server:

```bash
npm start
```

3. **Frontend Setup**

```bash
cd ../frontend
flutter pub get
```

Run the Flutter application:

```bash
flutter run
```

## 📖 Usage

After setting up the project, you can:

- Register a new user account or log in.
- Use the barcode scanner to add medicines to your personal inventory.
- Set expiry reminders for your medicines.
- Explore the map to find nearby pharmacies or donation centers.
- Initiate a donation for medicines that are approaching their expiry date.

## 🔮 Future Scope

We have an ambitious roadmap for MedSync+. Future enhancements include:

- **AI-powered OCR**: To scan expiry dates directly from medicine labels.
- **Voice-based Search**: For hands-free medicine lookups.
- **Offline Functionality**: To access your medicine list without an internet connection.
- **Integration with Pharmacy Databases**: To provide real-time stock information.
- **Expansion to Blood Donation**: Broadening the platform's scope to include blood donation tracking.
- **IoT Integration**: Smart medicine cabinets with automatic inventory tracking.
- **Multi-language Support**: Expanding beyond English and Nepali.
- **Advanced Analytics**: Machine learning insights for donation patterns and waste reduction.

## 🤝 Contributing

Contributions are what make the open-source community such an amazing place to learn, inspire, and create. Any contributions you make are greatly appreciated.

If you have a suggestion that would make this better, please fork the repo and create a pull request. You can also simply open an issue with the tag "enhancement".

1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

Distributed under the MIT License. See `LICENSE` for more information.

```
MIT License

Copyright (c) 2025 Santosh Dahal

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

## 📧 Contact

Santosh Dahal - dev@santoshdahal.info.np

Project Link: [https://github.com/saantdahal/MedSyncPlus](https://github.com/saantdahal/MedSyncPlus)
