# Haras AI - Windows Setup Guide

## Quick Start for Windows

### Option 1: Using the Executable (Easiest)

1. **Download the latest release**:
   - Go to the [Releases](https://github.com/MoatasimFaroog/haras-ai/releases) page
   - Download `haras-ai-windows.exe`

2. **Create a configuration file**:
   - In the same folder as the `.exe` file, create a file named `.env`
   - Copy the content from `.env.example` and fill in your values:
   
   ```env
   NODE_ENV=production
   PORT=5000
   
   # Postgres Database
   DATABASE_URL=postgresql://username:password@localhost:5432/haras
   DATABASE_SSL=0
   
   # Password security
   BCRYPT_ROUNDS=12
   PWD_PEPPER=your_strong_secret_here
   
   # JWT Secrets
   JWT_ACCESS_SECRET=your_access_secret
   JWT_REFRESH_SECRET=your_refresh_secret
   ACCESS_TTL=15m
   REFRESH_TTL=7d
   
   # CORS
   CORS_ORIGIN=http://localhost:5000
   
   # GitHub API Token (get from https://github.com/settings/tokens)
   GITHUB_TOKEN=ghp_your_github_token_here
   ```

3. **Install PostgreSQL** (if not already installed):
   - Download from: https://www.postgresql.org/download/windows/
   - Install and create a database named `haras`

4. **Run the application**:
   - Double-click `haras-ai-windows.exe`
   - Or open Command Prompt and run: `haras-ai-windows.exe`
   - Open your browser and go to: http://localhost:5000

### Option 2: Using Node.js (For Developers)

#### Prerequisites
- Node.js 18 or higher ([Download here](https://nodejs.org/))
- PostgreSQL database ([Download here](https://www.postgresql.org/download/windows/))

#### Installation Steps

1. **Clone or download the repository**:
   ```bash
   git clone https://github.com/MoatasimFaroog/haras-ai.git
   cd haras-ai
   ```

2. **Install dependencies**:
   ```bash
   npm install
   ```

3. **Configure environment**:
   - Copy `.env.example` to `.env`
   - Edit `.env` with your database and API credentials

4. **Set up the database**:
   - Create a PostgreSQL database named `haras`
   - The application will create tables automatically on first run

5. **Start the application**:
   ```bash
   npm start
   ```

6. **Access the application**:
   - Open your browser and go to: http://localhost:5000

## Building the Executable Yourself

If you want to build the Windows executable yourself:

```bash
# Install dependencies
npm install

# Build Windows executable
npm run build:exe

# The executable will be created in the dist/ folder
```

## Troubleshooting

### Port already in use
If port 5000 is already in use, change the `PORT` value in your `.env` file.

### Database connection error
- Make sure PostgreSQL is running
- Verify your `DATABASE_URL` in the `.env` file
- Check database credentials (username/password)

### GitHub token issues
- Generate a GitHub Personal Access Token at: https://github.com/settings/tokens
- Give it `repo` and `read:user` permissions
- Add it to your `.env` file as `GITHUB_TOKEN`

### Missing .env file
The executable looks for a `.env` file in the same directory. Make sure it exists and contains all required variables.

## Features

- 🔐 Secure user authentication with JWT
- 📊 OCR processing for documents
- 🔗 Odoo integration
- 📋 GitHub Pull Requests listing
- 🌐 Arabic/English interface

## Support

For issues or questions, please open an issue on GitHub: https://github.com/MoatasimFaroog/haras-ai/issues
