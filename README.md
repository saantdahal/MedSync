# MedSync+ — Smart Medicine Inventory & Donation Platform

![Platform](https://img.shields.io/badge/platform-Flutter-blue.svg)
![Backend](https://img.shields.io/badge/backend-Node.js-green.svg)
![Database](https://img.shields.io/badge/database-MongoDB-brightgreen.svg)
![License](https://img.shields.io/badge/license-MIT-blueviolet.svg)

MedSync+ is a comprehensive mobile application designed to tackle the critical issue of medicine wastage and accessibility. It empowers users to manage their home medicine inventory, receive timely expiry alerts, and donate surplus, unexpired medicines to those in need through a streamlined platform.

## 🧠 The Problem

Millions of medicines expire unused in households, contributing to significant waste. Simultaneously, many individuals and communities struggle to access basic and essential medications. The lack of a centralized system to track medicine expiry, facilitate donations, and locate available medicines creates a major gap in healthcare accessibility.

## ✨ Our Solution

MedSync+ bridges this gap by providing an all-in-one platform for:

- **Smart Inventory Management**: Easily track your medicines with expiry alerts.
- **Seamless Donations**: Connect with local health posts and NGOs to donate unexpired medicines before they go to waste.
- **Community Pharmacy Locator**: Find nearby pharmacies with specific medicines in stock.

<p align="center">
<img src="https://via.placeholder.com/800x400.png?text=MedSync+App+Showcase" alt="MedSync+ App Showcase">
</p>

*(Replace the placeholder with a GIF or screenshots of your application)*

## 🎯 Key Features

- **Barcode Scanning**: Quickly add medicines to your inventory by scanning their barcodes.
- **Expiry Alerts**: Receive push notifications to remind you of approaching expiry dates.
- **Donation System**: A user-friendly interface to donate medicines to verified receivers.
- **Google Maps Integration**: Visualize nearby health posts, donors, and pharmacies.
- **Smart Recommendations**: Get suggestions for alternative medicines with the same composition.
- **Community & Reputation**: A rating and review system to build trust within the community.
- **Admin Dashboard**: A web-based panel for managing users, donations, and platform statistics.

## 🏗️ Tech Stack

| Layer | Technology |
|-------|-----------|
| **Frontend** | Flutter (for Android, iOS, and Web) |
| **Backend** | Node.js + Express.js |
| **Database** | MongoDB (with Mongoose ODM) |
| **Authentication** | JWT (JSON Web Tokens) + bcrypt |
| **Maps** | Google Maps API |
| **Notifications** | Firebase Cloud Messaging (FCM) |
| **Image Storage** | Cloudinary or Firebase Storage |
| **Scheduled Jobs** | Node-cron |
| **Hosting** | Render / Vercel (Backend), Firebase Hosting (Web) |

## 📐 System Architecture

The application uses a robust client-server model to ensure a seamless and scalable experience.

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
git clone https://github.com/your-username/medsync-plus.git
cd medsync-plus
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

