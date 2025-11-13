# WhatsApp Calling Project

A legal and compliant WhatsApp calling system that allows you to upload phone number files and make rate-limited calls to avoid policy violations.

## Features

- **Legal Compliance**: Implements proper delays and rate limiting to respect WhatsApp policies
- **File Upload**: Support for CSV and Excel files containing phone numbers
- **Rate Limiting**: Configurable delays between calls (default: 30 seconds)
- **Call Tracking**: Complete logging and history of all calls made
- **Web Interface**: User-friendly React frontend for managing calls
- **WhatsApp Integration**: Uses WhatsApp Web API for authentication and calling
- **Missed Call Notifications**: Creates missed call notifications instead of actual calls

## Project Structure

```
Calling Project DR/
├── backend/                 # Node.js server
│   ├── server.js           # Main server file
│   ├── package.json        # Backend dependencies
│   └── .env.example        # Environment variables template
├── frontend/               # React web application
│   ├── src/
│   │   ├── App.js         # Main React component
│   │   ├── App.css        # Styling
│   │   └── index.js       # React entry point
│   ├── package.json       # Frontend dependencies
│   └── .env               # Frontend environment variables
├── uploads/               # Uploaded phone number files
├── logs/                  # Application logs
└── README.md             # This file
```

## Setup Instructions

### Prerequisites

- Node.js (v16 or higher)
- npm or yarn package manager
- Chrome/Chromium browser (for WhatsApp Web)

### Backend Setup

1. Navigate to the backend directory:
   ```bash
   cd backend
   ```

2. Install dependencies:
   ```bash
   npm install
   ```

3. Create environment file:
   ```bash
   copy .env.example .env
   ```

4. Start the backend server:
   ```bash
   npm start
   ```
   
   For development with auto-reload:
   ```bash
   npm run dev
   ```

The backend server will start on `http://localhost:3000`

### Frontend Setup

1. Navigate to the frontend directory:
   ```bash
   cd frontend
   ```

2. Install dependencies:
   ```bash
   npm install
   ```

3. Start the development server:
   ```bash
   npm start
   ```

The frontend will open at `http://localhost:3001`

## Usage Guide

### 1. WhatsApp Authentication

1. Open the application in your browser
2. Scan the QR code with your WhatsApp mobile app
3. Wait for the "WhatsApp Connected" status

### 2. Upload Phone Numbers

1. Prepare a CSV or Excel file with phone numbers
2. Drag and drop the file or click to upload
3. The system will automatically parse phone numbers from the file
4. Preview the extracted numbers before proceeding

### 3. Start Calling Process

1. Ensure WhatsApp is connected
2. Verify your uploaded numbers are correct
3. Click "Start Calling" to begin the process
4. The system will automatically:
   - Process calls with 30-second delays
   - Respect hourly rate limits (60 calls/hour)
   - Log all call attempts
   - Show real-time progress

### 4. Monitor Progress

- View real-time calling status
- Check call history and success rates
- Monitor rate limiting counters
- Stop the process anytime if needed

## Rate Limiting & Compliance

This application implements several safety measures:

- **30-second delay** between each call attempt
- **60 calls per hour** maximum limit
- **Proper error handling** for failed calls
- **Complete audit trail** of all activities
- **Manual stop controls** for immediate termination

## File Formats Supported

### CSV Format
```csv
Name,Phone,Email
John Doe,+1234567890,john@example.com
Jane Smith,9876543210,jane@example.com
```

### Excel Format
Any Excel file (.xlsx, .xls) with phone numbers in any column will be automatically parsed.

## Technical Details

### Backend Technologies
- Node.js with Express.js
- WhatsApp Web.js for WhatsApp integration
- Multer for file uploads
- Winston for logging
- CSV-parser and XLSX for file parsing

### Frontend Technologies
- React 18
- Axios for API calls
- React Dropzone for file uploads
- React Toastify for notifications

### Security Features
- CORS protection
- File type validation
- Rate limiting enforcement
- Error handling and logging

## Configuration

### Environment Variables (Backend)

```env
PORT=3000                    # Server port
CALL_DELAY_MS=30000         # Delay between calls (milliseconds)
MAX_CALLS_PER_HOUR=60       # Maximum calls per hour
LOG_LEVEL=info              # Logging level
```

### Customization Options

- Adjust call delays in `server.js`
- Modify rate limits as needed
- Customize file upload restrictions
- Configure logging levels and destinations

## Troubleshooting

### Common Issues

1. **WhatsApp Won't Connect**
   - Ensure you're using the same phone number
   - Try clearing browser cache
   - Restart the backend server

2. **File Upload Fails**
   - Check file format (CSV, Excel only)
   - Ensure file contains valid phone numbers
   - Check file size limits

3. **Calls Not Working**
   - Verify WhatsApp connection status
   - Check rate limiting counters
   - Review error logs in the console

### Log Files

- `logs/combined.log` - All application logs
- `logs/error.log` - Error logs only

## Legal Notice

This application is designed to comply with WhatsApp's terms of service by:
- Implementing appropriate delays between calls
- Respecting rate limiting guidelines
- Providing manual controls
- Creating audit trails

**Important**: Always ensure compliance with local telecommunications laws and WhatsApp's terms of service when using this application.

## Support

For issues or questions:
1. Check the troubleshooting section above
2. Review log files for error details
3. Ensure all dependencies are properly installed
4. Verify environment configuration

## License

This project is for educational and legitimate business use only. Please ensure compliance with all applicable laws and platform policies.