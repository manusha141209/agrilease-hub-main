# agrilease-hub-main

Agricultural Equipment Rental Platform - A modern web application for renting agricultural equipment with support for farmers and equipment owners.

## 🚀 Quick Start with Database

### Windows Users (Easiest)
```bash
# Just double-click this file:
start-app.bat
```

The script will automatically:
1. Install server dependencies
2. Start backend server (port 5000)
3. Start frontend (port 8082)

### Manual Setup

**Terminal 1 - Backend Server:**
```bash
cd server
npm install
npm start
```

**Terminal 2 - Frontend App:**
```bash
npm install
npm run dev
```

Visit the app at `http://localhost:8082`

## Available Scripts

- `npm run dev` - Development server with hot reload
- `npm run build` - Production build
- `npm run preview` - Preview production build
- `npm run test` - Run tests

### Server Scripts (from `server/` directory)
- `npm start` - Start backend server
- `npm run dev` - Start with auto-reload (requires nodemon)

## Technologies

- **Frontend:** Vite, React 18, TypeScript
- **UI:** Tailwind CSS, shadcn-ui
- **Navigation:** React Router
- **Backend:** Node.js, Express
- **Database:** SQLite3

## Features

✅ User Authentication (Login/Register)
✅ Equipment browsing and filtering
✅ Equipment rental booking with distance-based transport charges
✅ Farmer and Owner dashboards
✅ Multi-language support
✅ Responsive design
✅ Location-based filtering
✅ Digital wallet system
✅ Equipment ratings and reviews
✅ Persistent database (SQLite)

## Database

Data is stored in SQLite database at `server/agrilease.db`

**Tables:**
- users - User accounts
- equipment - Equipment listings
- bookings - Rental bookings
- notifications - User notifications
- wallet - Digital wallet
- ratings - Equipment reviews

See **[DATABASE_SETUP.md](DATABASE_SETUP.md)** for complete documentation.
See **[QUICKSTART.md](QUICKSTART.md)** for quick reference.
