# cPanel Deployment Guide

This guide will help you deploy your full-stack application to cpanel hosting with MySQL database.

## Prerequisites

- cpanel hosting account with Node.js support
- MySQL database access
- File manager or FTP access

## Step 1: Database Setup

### Create MySQL Database
1. Log into your cpanel
2. Go to **MySQL Databases**
3. Create a new database (e.g., `your_database_name`)
4. Create a MySQL user with a strong password
5. Add the user to the database with **ALL PRIVILEGES**
6. Note down:
   - Database name
   - Username
   - Password
   - Host (usually `localhost`)

### Database Configuration Options

**Option A: Using DATABASE_URL (Recommended)**
```
DATABASE_URL=mysql://username:password@localhost:3306/database_name
```

**Option B: Using Individual Variables**
```
DB_HOST=localhost
DB_PORT=3306
DB_USER=your_db_user
DB_PASSWORD=your_db_password
DB_NAME=your_database_name
```

## Step 2: Environment Variables

Create a `.env` file in your project root with:

```env
# Database Configuration (choose Option A OR Option B above)
DATABASE_URL=mysql://username:password@localhost:3306/database_name

# Security (REQUIRED - Generate strong, unique values)
JWT_SECRET=GENERATE-YOUR-OWN-SECURE-JWT-SECRET-HERE
SESSION_SECRET=GENERATE-YOUR-OWN-SESSION-SECRET-HERE

# Admin Credentials (REQUIRED for first login)
ADMIN_EMAIL=your-secure-admin-email@domain.com
ADMIN_PASSWORD=YourSecureAdminPassword123!
ADMIN_2FA_SECRET=YourSecure6DigitCode

# Payment Integration (Required for payments)
CRYPTOMUS_API_KEY=your-cryptomus-api-key
CRYPTOMUS_MERCHANT_ID=your-cryptomus-merchant-id

# Email Integration (Required for sending emails)
SENDGRID_API_KEY=your-sendgrid-api-key
SENDGRID_FROM_EMAIL=noreply@yourdomain.com

# Production Settings
NODE_ENV=production
PORT=process.env.PORT
```

**CRITICAL Security Requirements:**
- **NEVER use default or example credentials in production**
- Generate cryptographically strong JWT_SECRET (64+ random characters)
- Use a unique, strong admin password (12+ characters, mixed case, numbers, symbols)
- Choose your own 6-digit 2FA code (never use publicly known codes)
- All credentials MUST be unique to your deployment
- Never commit your `.env` file to version control
- Keep all secrets confidential and secure

## Step 3: File Upload

### Build the Application Locally (Optional but Recommended)
```bash
npm install
npm run build
```

### Upload Files
Upload these files/folders to your cpanel public_html directory (or subdirectory):

**Essential Files:**
- `server/` (entire folder)
- `shared/` (entire folder)
- `dist/` (entire folder, created after build)
- `package.json`
- `package-lock.json`
- `.env` (your environment file)
- `node_modules/` (or install via cpanel Node.js interface)

**Optional Files:**
- `client/` (source files, not needed for production)
- `drizzle.config.ts`
- `vite.config.ts`

## Step 4: CPanelfiguration

### Enable Node.js
1. In cpanel, go to **Software → Node.js Selector**
2. Create a new Node.js app:
   - **Node.js Version**: 18.x or higher
   - **Application Mode**: Production
   - **Application Root**: (your app folder)
   - **Application URL**: (your domain/subdomain)
   - **Application Startup File**: `dist/server/index.js`

### Install Dependencies
1. In the Node.js app interface, click **Run NPM Install**
2. Wait for installation to complete

### Set Environment Variables
1. In the Node.js app section, add environment variables from your `.env` file:
   - Click "Environment variables"
   - Add each variable one by one

## Step 5: Database Schema Setup

### Push Database Schema
If you have shell access, run:
```bash
npm run db:push --force
```

### Manual Database Setup (if above fails)
If you don't have shell access, you can create the database tables manually using phpMyAdmin:

1. Go to **phpMyAdmin** in cpanel
2. Select your database
3. Import the SQL schema:
   - Look for `database.sql` file in your project
   - If not available, the schema will be auto-created when the app starts
   - Check server logs for any database initialization errors

## Step 6: Start the Application

1. In cpanel Node.js interface, click **Start App**
2. Check the logs for any errors
3. Visit your application URL

## Step 7: Admin Access

1. Go to `your-domain/admin-login`
2. Use the admin credentials you set in your `.env` file:
   - **Email**: Your ADMIN_EMAIL value
   - **Password**: Your ADMIN_PASSWORD value
   - **2FA Code**: Your ADMIN_2FA_SECRET value

**SECURITY WARNING**: The 2FA system currently uses a static code (not time-based). Ensure your 2FA code is known only to you and never shared publicly.

## Troubleshooting

### Common Issues

**"Database not configured" error:**
- Check your database credentials in `.env`
- Ensure the MySQL database exists and user has proper permissions

**"Cannot find module" errors:**
- Run `npm install` in cpanel Node.js interface
- Check that all dependencies are installed

**404 errors:**
- Verify the Application Startup File is set to `dist/index.js`
- Ensure the build files are uploaded correctly

**2FA not working:**
- Check that `ADMIN_2FA_SECRET` is your chosen 6-digit code
- Verify admin user was created in database with `twoFactorEnabled = true`
- Remember: this is a static code system, not time-based TOTP

**Payment/Email features not working:**
- Verify Cryptomus API credentials are correct
- Check SendGrid API key and from email configuration
- Ensure all required environment variables are set

**App won't start:**
- Check Node.js logs in cpanel
- Verify `.env` file is in the correct location
- Ensure startup file path is correct (`dist/server/index.js`)
- Verify the app listens on `process.env.PORT` (cPanel manages the port automatically)

### Log Checking
Check logs in cpanel Node.js section for detailed error information.

### Database Verification
Use phpMyAdmin to verify:
1. Database tables were created
2. Admin user exists in `users` table
3. Admin user has `role = 'admin'` and `twoFactorEnabled = true`

## Security Recommendations

1. **Change Default Credentials**: Update admin email, password, and 2FA secret
2. **Use Strong Secrets**: Generate cryptographically strong JWT and session secrets
3. **Enable HTTPS**: Configure SSL certificate in cpanel
4. **Regular Updates**: Keep dependencies updated
5. **Backup Database**: Set up regular MySQL backups

## Support

If you encounter issues:
1. Check cpanel Node.js logs
2. Verify all environment variables are set correctly
3. Ensure database connectivity
4. Contact your hosting provider for Node.js or database issues

---

**Note**: This application is configured for cpanel shared hosting. Some features might need adjustment for VPS or dedicated servers.