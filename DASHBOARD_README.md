# 🎯 Face Recognition Attendance System Dashboard

A modern, responsive web dashboard for managing face recognition-based attendance tracking. This dashboard provides a complete user interface for all system operations without requiring manual backend interactions.

![Dashboard Preview](https://cdn.dribbble.com/userupload/43568924/file/original-c5f8e416f36839935664a2528bbce6dc.png?resize=1600x1200&vertical=center)

## ✨ Features

### 🔐 **Authentication & Security**
- Secure JWT-based authentication
- Automatic token management (localStorage + cookies)
- Session persistence and validation
- Admin user management

### 📊 **Live Dashboard**
- Real-time system statistics
- Employee count and attendance metrics
- Active RTSP stream monitoring
- System performance indicators

### 📸 **Live Face Detection**
- Real-time webcam integration
- WebSocket-based detection streaming
- Visual face recognition feedback
- Confidence score display

### 👥 **Employee Management**
- Add/view registered employees
- Multiple photo upload for training
- Employee status tracking
- Registration date management

### 📹 **RTSP Stream Management**
- Add/remove RTSP camera streams
- Start/stop stream monitoring
- Live video preview with bounding boxes
- Stream status monitoring

### 📈 **Reports & Analytics**
- Attendance tracking and history
- Downloadable reports
- Date-based filtering
- Performance analytics

### ⚙️ **System Settings**
- Face recognition tolerance adjustment
- Detection threshold configuration
- Callback URL management
- System preferences

## 🚀 Quick Start

### Method 1: Using the Setup Script (Recommended)
```bash
# Make the script executable and run it
chmod +x start_dashboard.sh
./start_dashboard.sh
```

### Method 2: Manual Setup
```bash
# Install dependencies
pip3 install -r requirements.txt

# Start the server
python3 -m uvicorn main:app --host 0.0.0.0 --port 8001 --reload
```

## 🌐 Access Points

After starting the server:

- **Dashboard**: http://localhost:8001
- **API Documentation**: http://localhost:8001/docs
- **Configuration**: http://localhost:8001/config
- **WebSocket Test**: http://localhost:8001/ws/test

## 🔑 Default Credentials

```
Username: admin
Password: admin
```

**⚠️ IMPORTANT**: Change the default admin password immediately after first login!

## 📱 Dashboard Sections

### 1. **Main Dashboard**
- System overview with key metrics
- Live camera feed with face detection
- Recent attendance activity
- Quick action buttons

### 2. **Live Detection**
- Real-time webcam face recognition
- WebSocket-powered streaming
- Visual detection feedback
- Recognition confidence display

### 3. **Employee Management**
- View all registered employees
- Add new employees with photos
- Employee registration history
- Quick employee search

### 4. **Attendance Records**
- Daily attendance tracking
- Date-based filtering
- Employee attendance history
- Export capabilities

### 5. **RTSP Streams**
- Manage IP camera streams
- Real-time video monitoring
- Stream control (start/stop)
- Multiple camera support

### 6. **Reports**
- Generate attendance reports
- Download data in various formats
- Analytics and insights
- Historical data analysis

### 7. **Settings**
- Face recognition parameters
- System configuration
- Callback settings
- User management

## 🔧 API Integration

The dashboard automatically handles all API communications:

- **Authentication**: JWT tokens managed automatically
- **Face Registration**: Multi-image upload with progress
- **Real-time Detection**: WebSocket streaming
- **Stream Management**: RTSP control and monitoring
- **Configuration**: Live settings updates

## 🎨 Design Features

### Modern UI Components
- Clean, minimalist design inspired by modern dashboards
- Responsive layout for desktop and mobile
- Smooth animations and transitions
- Intuitive navigation and controls

### Visual Feedback
- Real-time status indicators
- Toast notifications for user actions
- Loading states and progress indicators
- Error handling with user-friendly messages

### Accessibility
- Keyboard navigation support
- Screen reader friendly
- High contrast mode compatibility
- Mobile-responsive design

## 🔌 WebSocket Integration

Real-time features powered by WebSocket connections:

```javascript
// Auto-connecting to detection service
const wsUrl = `ws://${window.location.host}/ws/detection?token=${token}`;
wsConnection = new WebSocket(wsUrl);

// Real-time face detection results
wsConnection.onmessage = (event) => {
    const results = JSON.parse(event.data);
    // Update UI with detection results
};
```

## 📊 Data Flow

1. **User Authentication**: Login → JWT Token → Stored securely
2. **Face Registration**: Photos Upload → Processing → Database Storage
3. **Live Detection**: Webcam/RTSP → WebSocket → Real-time Results
4. **Stream Management**: UI Controls → API Calls → Stream Status Updates
5. **Reports**: Data Query → Processing → Download/Display

## 🛡️ Security Features

- **JWT Authentication**: Secure token-based authentication
- **Auto-refresh**: Automatic token renewal
- **Session Management**: Secure session handling
- **API Protection**: All endpoints require authentication
- **Input Validation**: Client and server-side validation

## 🔧 Configuration

### Face Recognition Settings
- **Tolerance**: Similarity threshold for face matching
- **Detection Threshold**: Confidence level for face detection
- **Callback URL**: External webhook for attendance events

### Stream Settings
- **RTSP URLs**: IP camera connection strings
- **Stream Quality**: Video resolution and frame rate
- **Detection Frequency**: How often to process frames

## 📱 Mobile Support

The dashboard is fully responsive and works on:
- Desktop computers
- Tablets
- Mobile phones
- Modern browsers (Chrome, Firefox, Safari, Edge)

## 🔄 Auto-refresh Features

- Dashboard statistics update every 30 seconds
- Real-time activity feed
- Stream status monitoring
- Automatic reconnection on connection loss

## 🎯 Usage Tips

1. **First Time Setup**: Use admin/admin to login, then change password
2. **Adding Employees**: Upload multiple clear photos for better recognition
3. **RTSP Streams**: Test stream URLs before adding to system
4. **Live Detection**: Allow camera permissions when prompted
5. **Reports**: Use date filters to narrow down attendance data

## 🆘 Troubleshooting

### Common Issues

**Login Problems**
- Clear browser cache and cookies
- Check if server is running on correct port
- Verify admin credentials

**Camera Access**
- Ensure HTTPS for webcam access (or localhost)
- Check browser permissions
- Verify camera is not in use by other apps

**RTSP Streams**
- Verify stream URL format
- Check network connectivity
- Ensure camera credentials are correct

**WebSocket Errors**
- Check firewall settings
- Verify server WebSocket support
- Clear browser cache

## 🔮 Future Enhancements

- Advanced analytics and reporting
- Multi-language support
- Mobile app integration
- Advanced user role management
- Cloud storage integration
- Real-time notifications
- Attendance scheduling
- Biometric integration

## 📞 Support

For technical support or questions:
- Check the API documentation at `/docs`
- Review server logs in the `logs/` directory
- Verify configuration in the `/config` endpoint

---

**Developed with ❤️ for modern attendance management**

*Copyright © 2025 Face Recognition Attendance System. All rights reserved.*
