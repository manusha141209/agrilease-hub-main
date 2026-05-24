# Agrilease Hub Database - Quick Start Guide

## What Changed?
Your data is now stored in a **SQLite database** instead of browser localStorage. This means:
- ✅ Data persists permanently
- ✅ Multiple users can use the app simultaneously
- ✅ Professional database structure
- ✅ Better security and performance

## Quick Start (Windows)

### Option 1: Automatic Setup (Easiest)
1. Double-click **`start-app.bat`** in the project folder
2. Two terminal windows will open automatically
3. Wait for "Setup Complete!" message
4. The frontend will open automatically

### Option 2: Manual Setup

#### Terminal 1 - Backend Server:
```powershell
cd server
npm install
npm start
```

#### Terminal 2 - Frontend App (after seeing "Server running"):
```powershell
npm run dev
```

Then open: **http://localhost:8082**

## What to Test

### 1. **User Registration**
- Sign up as Farmer or Owner
- Data saves to database

### 2. **Equipment Booking**
- Browse equipment
- Book with transport distance charge
- View booking in dashboard

### 3. **Bookings & History**
- All bookings saved to database
- View rental history with cost breakdown

### 4. **Wallet & Transactions**
- Add money to wallet
- All transactions recorded

### 5. **Notifications**
- Booking confirmations save to database
- All users get notified

## Database Files

**Location:** `server/agrilease.db`

This is your SQLite database file containing:
- User accounts
- Equipment listings
- Bookings with distance charges
- Notifications
- Wallet balances
- Equipment ratings

**Backup:** Make a copy of this file to backup your data!

## Troubleshooting

### ❌ "npm: command not found"
→ Install Node.js from https://nodejs.org/

### ❌ "Port 5000 is already in use"
→ Open `server/server.js` and change `const PORT = 5000;` to `6000` or another number

### ❌ "Cannot connect to server"
→ Make sure backend terminal shows "Server running on http://localhost:5000"

### ❌ "Database is locked"
→ Close all terminals and delete `server/agrilease.db`, restart

## API Reference

All data operations use RESTful API:

```
Base URL: http://localhost:5000/api

Users:     POST /auth/login, POST /auth/register
Equipment: GET/POST/PUT /equipment
Bookings:  GET/POST /bookings
Wallet:    GET/PUT /wallet
Ratings:   GET/POST /ratings
Notifications: GET/POST /notifications
```

## File Structure

```
agrilease-hub/
├── server/
│   ├── server.js (Express server)
│   ├── database.js (SQLite setup)
│   ├── agrilease.db (Database file)
│   └── package.json
├── src/
│   ├── lib/
│   │   ├── api.ts (API client functions)
│   │   └── mockData.ts (still available for defaults)
│   └── ... (React components)
├── start-app.bat (Windows quick start)
├── DATABASE_SETUP.md (Full documentation)
└── ... (other files)
```

## Key Features Implemented

✅ **Full Authentication** - Login/Register with database
✅ **Equipment Management** - Add, edit, delete equipment
✅ **Booking System** - With distance-based transport charges
✅ **Digital Wallet** - Add money, track transactions
✅ **Notifications** - For all booking events
✅ **Ratings System** - User reviews for equipment
✅ **Multi-Season Pricing** - Different rates by season

## Environment Details

- **Frontend:** React 18 + TypeScript + Vite
- **Backend:** Node.js + Express
- **Database:** SQLite3
- **API:** RESTful JSON API
- **Port:** Backend 5000, Frontend 8082

## Security Notes

Currently using basic authentication. For production:
- ✓ Add JWT authentication
- ✓ Add password hashing (bcrypt)
- ✓ Add HTTPS
- ✓ Add request validation
- ✓ Add rate limiting

## Support

For issues:
1. Check that both terminals are running
2. Check `DATABASE_SETUP.md` for more details
3. Verify ports 5000 and 8082 are available
4. Delete `server/agrilease.db` and restart if database is corrupted

## Next Steps

1. ✓ Database setup complete
2. ⇨ Migrate existing localStorage data to database (optional)
3. ⇨ Add JWT authentication
4. ⇨ Deploy to production server
