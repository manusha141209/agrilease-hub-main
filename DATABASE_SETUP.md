# Database Setup Guide - Agrilease Hub

## Overview
The application now uses SQLite database with Node.js/Express backend API instead of localStorage. All data (users, equipment, bookings, notifications, wallet, ratings) is stored in a persistent database.

## Database Structure

### Tables Created:
1. **users** - Login credentials and user information
2. **equipment** - Agricultural equipment listings
3. **bookings** - Equipment rental bookings
4. **notifications** - User notifications
5. **wallet** - User wallet balance
6. **wallet_transactions** - Transaction history
7. **ratings** - Equipment ratings and reviews

## Setup Instructions

### Step 1: Install Server Dependencies
```bash
cd server
npm install
```

This installs:
- **express** - Web framework
- **sqlite3** - SQLite database
- **cors** - Cross-Origin Resource Sharing
- **body-parser** - Parse request bodies

### Step 2: Start the Backend Server
```bash
cd server
npm start
```

Or for development with auto-reload:
```bash
npm run dev
```

The server will run on **http://localhost:5000**

### Step 3: Start the React App (in separate terminal)
```bash
npm run dev
```

The app will run on **http://localhost:8082** (or next available port)

## API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user

### Equipment
- `GET /api/equipment` - Get all equipment
- `POST /api/equipment` - Add new equipment
- `GET /api/equipment/:id` - Get equipment by ID
- `PUT /api/equipment/:id` - Update equipment
- `DELETE /api/equipment/:id` - Delete equipment

### Bookings
- `GET /api/bookings` - Get all bookings
- `POST /api/bookings` - Create booking
- `GET /api/bookings/farmer/:email` - Get farmer's bookings
- `PUT /api/bookings/:id` - Update booking

### Notifications
- `GET /api/notifications/:userEmail` - Get user notifications
- `POST /api/notifications` - Add notification

### Wallet
- `GET /api/wallet/:email` - Get wallet balance
- `PUT /api/wallet/:email` - Update wallet balance
- `POST /api/wallet/transaction` - Add transaction
- `GET /api/wallet/transactions/:email` - Get transactions

### Ratings
- `GET /api/ratings/:equipmentId` - Get equipment ratings
- `POST /api/ratings` - Add rating

## Data Files

### Database File
- **server/agrilease.db** - SQLite database file (created automatically)

## Usage

The React application uses the API client functions from `src/lib/api.ts`:

```typescript
// Example: Get all equipment
import { getEquipmentAPI } from '@/lib/api';

const equipment = await getEquipmentAPI();
```

All operations that previously used localStorage now use these API functions.

## Features Included

✅ User authentication (login/register)
✅ Equipment management (add/edit/delete)
✅ Booking system with distance-based transport charges
✅ Notifications system
✅ Digital wallet with transactions
✅ Equipment ratings and reviews
✅ Multi-season pricing for equipment

## Database Schema Details

### Users Table
- email, password, name, mobile, role (farmer/owner), createdAt

### Equipment Table
- Complete equipment details with location, images, pricing by season
- GPS coordinates for distance calculation

### Bookings Table
- Booking details including transport charges and distance
- Machine rental cost separated from transport cost

### Additional Tables
- Notifications for user communication
- Wallet for digital payments
- Ratings for user reviews

## Import Default Data

To load default equipment and test data, you can use the provided data in `src/lib/mockData.ts` and import it through the API.

## Troubleshooting

1. **Port 5000 already in use:**
   - Change PORT in `server/server.js`

2. **CORS errors:**
   - Ensure backend server is running
   - Check `API_BASE_URL` in `src/lib/api.ts`

3. **Database locked error:**
   - Close other instances of the app
   - Delete `server/agrilease.db` and restart

4. **Dependencies not installed:**
   ```bash
   cd server
   npm install
   ```

## Next Steps

1. Replace all localStorage calls with API calls
2. Add JWT authentication for security
3. Add data validation
4. Add error handling
5. Deploy to production server
