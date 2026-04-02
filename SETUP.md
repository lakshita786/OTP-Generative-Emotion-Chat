# Emotion Chat - Quick Start Guide

## Prerequisites

You only need **Node.js** installed on your device. Download it from [nodejs.org](https://nodejs.org/) if you don't have it.

To check if Node.js is installed:
```bash
node --version
npm --version
```

## Running the App

Choose the method that matches your system:

### Windows (Command Prompt)

1. Open Command Prompt
2. Navigate to the project folder
3. Run:
```bash
start.bat
```

### Windows (PowerShell)

1. Open PowerShell
2. Navigate to the project folder
3. Run:
```powershell
.\start.ps1
```

If you get an error about execution policies, run this first:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Mac / Linux

1. Open Terminal
2. Navigate to the project folder
3. Run:
```bash
chmod +x start.sh
./start.sh
```

### Manual Setup (Any Platform)

If the scripts don't work, you can manually run:

```bash
# Install dependencies (only needed once)
npm install

# Start the development server
npm run dev
```

## What Happens After Running

1. Dependencies will be installed (if not already installed)
2. The dev server will start
3. Open your browser and go to: **http://localhost:8080/**
4. You should see the Emotion Chat app

## Using the App

### Generate OTP
1. Click "Generate OTP Code"
2. Share the 6-digit code with your chat partner
3. Click "Enter Chat" when ready

### Connect with OTP
1. Ask your partner for their OTP code
2. Enter the 6-digit code in the input field
3. Click "Connect to Chat"

### Send Messages
1. Type your message in the input box
2. Press Enter or click the Send button
3. The app will detect your emotion automatically
4. Enable "AI Assistant" toggle for AI responses

## Features

- **OTP-Based Connections**: Secure peer-to-peer connections using one-time codes
- **Emotion Detection**: Automatic emotion recognition on messages (local mode uses keyword matching)
- **AI Assistant**: Optional AI responses to continue conversations (requires Supabase setup for advanced AI)
- **Local Fallback Mode**: Works even without Supabase configuration
- **Real-Time Chat**: Live message exchange with timestamps

## Troubleshooting

### "npm not found" error
- Node.js is not installed or not in your PATH
- Download and install from [nodejs.org](https://nodejs.org/)
- Restart your terminal after installation

### Port 8080 already in use
- Another app is using port 8080
- Stop that app, or modify `vite.config.ts` to use a different port

### Can't run `.sh` file on Mac/Linux
- Run `chmod +x start.sh` to make it executable
- Then try `./start.sh` again

### Getting "[object Object]" error
- Your Supabase configuration may be invalid
- The app automatically falls back to local mode (storing data in browser storage)
- This is normal and the app will still work for testing

## Local Mode vs Supabase Mode

### Local Mode (Always Works)
- Data stored in browser storage
- Works without any configuration
- Good for testing on a single machine
- Messages are only visible in the same browser

### Supabase Mode (Cloud)
- Requires valid Supabase project URL and API key
- Data synced across devices
- Real-time cross-browser chat
- Configure by updating `.env` file with your Supabase credentials

## Next Steps

- Modify the app code in `src/` as needed
- Add your Supabase project URL to `.env` for cloud mode
- Build production version: `npm run build`

## Support

For issues or questions, check the project's GitHub repository.
