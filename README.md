# IDentix — Face Recognition Attendance System

[![Python](https://img.shields.io/badge/Python-3.10-3776AB?logo=python)](https://python.org)
[![FastAPI](https://img.shields.io/badge/FastAPI-0.95-009688?logo=fastapi)](https://fastapi.tiangolo.com)
[![PyTorch](https://img.shields.io/badge/PyTorch-1.13-EE4C2C?logo=pytorch)](https://pytorch.org)
[![OpenCV](https://img.shields.io/badge/OpenCV-4.6-5C3EE8?logo=opencv)](https://opencv.org)
[![FaceNet](https://img.shields.io/badge/FaceNet-InceptionResnetV1-blue)](https://github.com/timesler/facenet-pytorch)
[![Docker](https://img.shields.io/badge/Docker-Ready-2496ED?logo=docker)](https://docker.com)

> **A production-ready face recognition attendance system** — real-time face detection, recognition, and attendance tracking with a modern web dashboard, RTSP camera support, and JWT-authenticated REST API.

---

## Architecture

```
┌──────────────────────────────────────────────────────────────────┐
│                       IDentix System                             │
├──────────────────────────────────────────────────────────────────┤
│  ┌──────────────┐    ┌──────────────────────────────────────┐   │
│  │  Webcam /    │    │  FastAPI Backend                     │   │
│  │  RTSP Stream │───►│  ┌────────────────────────────────┐  │   │
│  └──────────────┘    │  │  Face Pipeline                 │  │   │
│                       │  │  MTCNN → FaceNet → Classifier  │  │   │
│  ┌──────────────┐    │  └────────────────────────────────┘  │   │
│  │  Web         │    │  JWT Auth · SQLite · WebSocket       │   │
│  │  Dashboard   │◄───┤  Jinja2 Templates · REST API         │   │
│  └──────────────┘    └──────────────────────────────────────┘   │
└──────────────────────────────────────────────────────────────────┘
```

## Features

### 🎯 Face Recognition Engine
- **MTCNN Detection** — Multi-task Cascaded Convolutional Networks for accurate face detection
- **FaceNet Embeddings** — InceptionResnetV1 for generating 512-dim face embeddings
- **Real-Time Recognition** — Live webcam and RTSP stream face matching
- **Confidence Scoring** — Distance-based matching with configurable tolerance

### 📹 RTSP Stream Integration
- **Multi-Camera Support** — Add/remove multiple RTSP camera streams
- **Live Bounding Boxes** — Real-time face detection overlay on video feed
- **Stream Health Monitoring** — Automatic stream status tracking

### 📊 Web Dashboard
- **Live Attendance** — Real-time face detection and recognition display
- **Employee Management** — Register employees with multiple training photos
- **Reports & Analytics** — Downloadable attendance reports with date filtering
- **System Settings** — Recognition tolerance, detection thresholds, callback URLs

### 🔐 Security & Auth
- **JWT Authentication** — Token-based secure access to all endpoints
- **Session Management** — Automatic token refresh and session persistence
- **User Management** — Admin controls for user accounts

### 🐳 Docker Support
- **Containerized Deployment** — Single-container setup with Docker
- **Persistent Storage** — Volume-mounted logs and database
- **Auto-Restart** — Resilient service management

## Quick Start

### Prerequisites
- Python 3.10+
- Docker (optional)

### Docker Setup (Recommended)

```bash
docker compose up --build
# → Dashboard at http://localhost:8000
```

### Manual Setup

```bash
# 1. Clone the repository
git clone https://github.com/JimmYCHUU/IDentix.git
cd IDentix

# 2. Create virtual environment
python -m venv .venv && source .venv/bin/activate

# 3. Install dependencies
pip install -r requirements.txt

# 4. Download face recognition models
# (models included in repo for offline use)
#   - nn4.small2.v1.t7 (OpenFace NN4)
#   - shape_predictor_68_face_landmarks.dat (dlib landmarks)

# 5. Run the application
uvicorn main:app --reload --host 0.0.0.0 --port 8000

# → Dashboard at http://localhost:8000
```

## Tech Stack

| Layer | Technology | Purpose |
|-------|-----------|---------|
| **Backend** | FastAPI, Python 3.10 | REST API, WebSocket, async processing |
| **Face Detection** | MTCNN (FaceNet) | Real-time face detection |
| **Face Recognition** | InceptionResnetV1 | 512-dim face embedding generation |
| **Face Alignment** | dlib (OpenFace) | Facial landmark detection & alignment |
| **Computer Vision** | OpenCV 4.6 | Video capture, frame processing |
| **Database** | SQLite (SQLAlchemy) | User data, attendance records |
| **Auth** | JWT + passlib | Token authentication & password hashing |
| **Templates** | Jinja2 | Server-side rendered web dashboard |
| **Containerization** | Docker | Single-container deployment |

## API Endpoints

### Authentication

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/api/auth/register` | Register new admin user |
| POST | `/api/auth/login` | Login & receive JWT |

### Face Recognition

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/api/face/detect` | Detect faces in uploaded image |
| POST | `/api/face/recognize` | Recognize face from image |
| POST | `/api/face/register` | Register employee with face photos |
| POST | `/api/face/train` | Train classifier on registered faces |
| WebSocket | `/ws/face/stream` | Real-time face detection stream |

### Attendance

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/attendance` | Attendance records with filters |
| POST | `/api/attendance/mark` | Manually mark attendance |
| GET | `/api/attendance/report` | Download attendance report |

### RTSP Management

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/streams` | List configured streams |
| POST | `/api/streams` | Add new RTSP stream |
| DELETE | `/api/streams/:id` | Remove RTSP stream |

## Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `JWT_SECRET` | JWT signing secret | (auto-generated) |
| `FACE_TOLERANCE` | Recognition tolerance (0.0–1.0) | `0.6` |
| `DETECTION_THRESHOLD` | Detection confidence threshold | `0.9` |
| `DEV` | Development mode flag | `1` |
| `CALLBACK_URL` | External callback for detections | — |

## License

MIT

## About

IDentix is a face recognition attendance system that combines MTCNN face detection, FaceNet embeddings, and a FastAPI backend to provide real-time face recognition, RTSP camera integration, and a modern web dashboard for attendance management.
