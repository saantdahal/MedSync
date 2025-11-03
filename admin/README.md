# MedSync+ Admin Panel

<p align="center">
  <img src="https://drive.google.com/uc?export=view&id=1Y3EiQHGVRyEFqLbkUtNV4uOSnU_qxlpa" alt="MedSync+ Admin" width="200"/>
</p>

![Next.js](https://img.shields.io/badge/Next.js-000000?style=for-the-badge&logo=next.js&logoColor=white)
![React](https://img.shields.io/badge/React-20232A?style=for-the-badge&logo=react&logoColor=61DAFB)
![TypeScript](https://img.shields.io/badge/TypeScript-007ACC?style=for-the-badge&logo=typescript&logoColor=white)
![Tailwind CSS](https://img.shields.io/badge/Tailwind_CSS-38B2AC?style=for-the-badge&logo=tailwind-css&logoColor=white)

Admin dashboard for MedSync+ — Smart Medicine Inventory & Donation Platform. Built with Next.js 16, this web application provides administrators with tools to manage users, medicines, donations, and system analytics.

## 🚀 Features

- **Dashboard Analytics**: Overview of system metrics, user stats, and donation trends
- **User Management**: View, edit, and manage user accounts and roles
- **Medicine Inventory**: Monitor and manage medicine stock across health posts
- **Donation Management**: Review and approve donation requests
- **Health Post Administration**: Manage health post locations and details
- **Reports & Analytics**: Generate reports on donations, inventory, and user activity
- **Real-time Notifications**: Live updates on system events
- **Responsive Design**: Optimized for desktop and tablet administration
- **Secure Authentication**: JWT-based admin authentication with role permissions

## 🏗️ Architecture

Built with **Next.js 16** using the App Router:

- **App Router**: File-based routing with layouts and loading states
- **Server Components**: Optimized rendering and data fetching
- **Client Components**: Interactive UI elements with React hooks
- **API Routes**: Serverless API endpoints for admin operations
- **Tailwind CSS**: Utility-first styling with custom design system

## 📁 Project Structure

```
admin/
├── src/
│   ├── app/                    # Next.js App Router
│   │   ├── (auth)/            # Authentication routes
│   │   ├── (dashboard)/       # Protected dashboard routes
│   │   ├── api/               # API routes
│   │   ├── globals.css        # Global styles
│   │   ├── layout.tsx         # Root layout
│   │   └── page.tsx           # Home page
│   ├── components/            # Reusable UI components
│   │   ├── ui/               # Base UI components
│   │   ├── forms/            # Form components
│   │   └── charts/           # Chart components
│   ├── hooks/                # Custom React hooks
│   ├── lib/                  # Utility libraries
│   ├── services/             # API service functions
│   └── utils/                # Helper functions
├── public/                   # Static assets
├── .env.local               # Environment variables
└── tailwind.config.js       # Tailwind configuration
```

## 🛠️ Tech Stack

### Frontend Framework

- **Next.js 16**: React framework with App Router
- **React 19**: UI library with concurrent features
- **TypeScript**: Type-safe JavaScript

### Styling

- **Tailwind CSS 4**: Utility-first CSS framework
- **PostCSS**: CSS processing

### Development Tools

- **ESLint**: Code linting
- **TypeScript**: Type checking

## 📋 Prerequisites

- Node.js 18.17 or later
- npm or yarn package manager
- Access to MedSync+ Backend API

## 🚀 Getting Started

1. **Clone the repository**

   ```bash
   git clone https://github.com/saantdahal/MedSyncPlus.git
   cd MedSyncPlus/admin
   ```

2. **Install dependencies**

   ```bash
   npm install
   ```

3. **Environment Setup**

   ```bash
   cp .env.example .env.local
   ```

   Update `.env.local` with your configuration:

   ```env
   NEXT_PUBLIC_API_URL=http://localhost:5000
   NEXTAUTH_SECRET=your-secret-key
   NEXTAUTH_URL=http://localhost:3000
   ```

4. **Run the development server**

   ```bash
   npm run dev
   ```

5. **Open your browser**

   Navigate to [http://localhost:3000](http://localhost:3000)

## 📜 Available Scripts

- `npm run dev` - Start development server
- `npm run build` - Build for production
- `npm run start` - Start production server
- `npm run lint` - Run ESLint

## 🔧 Configuration

### Environment Variables

| Variable              | Description            | Default                 |
| --------------------- | ---------------------- | ----------------------- |
| `NEXT_PUBLIC_API_URL` | Backend API base URL   | `http://localhost:5000` |
| `NEXTAUTH_SECRET`     | NextAuth.js secret key | Required                |
| `NEXTAUTH_URL`        | NextAuth.js URL        | `http://localhost:3000` |

## 🌐 API Integration

The admin panel integrates with the MedSync+ Backend API:

- **Authentication**: JWT token-based auth
- **Data Fetching**: Server-side and client-side data fetching
- **Real-time Updates**: WebSocket connections for live data

## 📱 Responsive Design

- **Desktop**: Full dashboard with sidebar navigation
- **Tablet**: Collapsible sidebar with touch-friendly controls
- **Mobile**: Not supported (admin use only)

## 🔒 Security

- **Authentication**: Secure login with JWT tokens
- **Authorization**: Role-based access control
- **Data Validation**: Client and server-side validation
- **HTTPS**: Enforced in production

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](../LICENSE) file for details.

## 👥 Authors

- **Santosh Dahal** - _Initial work_ - [saantdahal](https://github.com/saantdahal)

## 🙏 Acknowledgments

- MedSync+ Team
- Next.js Community
- Open source contributors

---

<p align="center">Made with ❤️ for healthcare professionals</p>
