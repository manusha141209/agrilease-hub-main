# Quick Testing Guide

## Starting the Application

```bash
cd "c:\Users\Manusha\Downloads\agrilease-hub-main - Copy\agrilease-hub-main"
npm run dev
```

Server will be available at: `http://localhost:8081`

## Test Credentials

### Farmer Account (Can browse and book equipment)
- **Email**: `farmer@agrirent.com`
- **Password**: `farmer123`
- **Expected redirect after login**: `/equipment` (Browse Equipment Page)

### Admin Account (Can manage equipment and approve bookings)
- **Email**: `admin@agrirent.com`
- **Password**: `admin123`
- **Login tab**: Choose "Owner Login" tab
- **Expected redirect after login**: `/owner-dashboard` (Admin Dashboard)

## Testing Checklist

- [ ] Farmer login works and redirects to `/equipment`
- [ ] Equipment list loads with all equipment visible
- [ ] Search functionality works
- [ ] Category filters work
- [ ] Weather display shows current weather
- [ ] Location display shows user location
- [ ] Can click "Book Now" on equipment items
- [ ] Admin login works and redirects to `/owner-dashboard`
- [ ] Navigation header shows correct links for logged-in user
- [ ] "Browse Equipment" link works in header
- [ ] "Dashboard" link works in header
- [ ] Logout works properly
- [ ] After logout, redirects to landing page

## Common Issues & Solutions

### Issue: Page stays on login after clicking login
**Solution**: 
- Press F12 to open DevTools
- Go to Console tab
- Check for error messages
- Clear localStorage and try again

### Issue: Equipment images don't load
**Solution**:
- Check that `public/images/` folder has all image files
- Check browser console for 404 errors
- Images should have exact names matching the paths in mockData.ts

### Issue: Location not showing
**Solution**:
- Allow browser to access geolocation
- Check browser permissions for the site
- Location is optional and won't block page loading

### Issue: Equipment list empty
**Solution**:
- Check browser console for errors
- Ensure localStorage is initialized (clear and reload)
- Check that mockData.ts has defaultEquipment array

## Development Mode Features

- **Hot Module Reloading (HMR)**: Changes to files auto-reload in browser
- **Console Logs**: Check browser DevTools Console for debugging info
- **React DevTools**: Install React DevTools browser extension for better debugging
- **Network Tab**: Check for failed image/asset loads
