# 360EDU Capstone Project

Dự án quản lý trung tâm giáo dục 360EDU - FPT Capstone Project

**Hệ thống toàn diện cho quản lý trung tâm giáo dục** bao gồm quản lý học sinh, giáo viên, lớp học, khóa học, điểm danh, thanh toán, và hơn thế nữa.

---

## Table of Contents

- [Tech Stack](#tech-stack)
- [Cấu trúc Dự án](#cấu-trúc-dự-án)
- [Kiến trúc Hệ thống](#kiến-trúc-hệ-thống)
- [Luồng Dữ liệu](#luồng-dữ-liệu)
- [Các Module Chính](#các-module-chính)
- [Hướng dẫn Cài đặt](#hướng-dẫn-cài-đặt)
- [Chạy Ứng dụng](#chạy-ứng-dụng)
- [Kết nối API](#kết-nối-api)

---

## Tech Stack

### Frontend
| Công nghệ | Phiên bản | Mục đích |
|-----------|---------|---------|
| **React** | 19.1.1 | JavaScript library cho UI |
| **Vite** | 7.1.7 | Build tool & Dev server (cực nhanh) |
| **TailwindCSS** | 3.4.18 | CSS framework cho styling |
| **React Router** | 7.9.4 | Client-side routing & navigation |
| **Axios** | 1.12.2 | HTTP client cho API calls |
| **Quill** | 2.0.3 | Rich text editor cho content |
| **Lucide React** | 0.548.0 | Icon library |
| **PostCSS** | 8.5.6 | CSS processing |

### Backend
| Công nghệ | Phiên bản | Mục đích |
|-----------|---------|---------|
| **Spring Boot** | 3.5.6 | Framework chính cho backend |
| **Spring Data JPA** | - | ORM & database operations |
| **Spring Security** | - | Authentication & authorization |
| **Spring Mail** | - | Email sending functionality |
| **JWT (jjwt)** | 0.11.5 | Token-based authentication |
| **MapStruct** | 1.5.5.Final | Object mapping (DTO ↔ Entity) |
| **Cloudinary** | 1.36.0 | Cloud image storage |
| **Java** | 17 | JDK version |
| **Maven** | - | Build & dependency management |

### Database
| Công nghệ | Chi tiết |
|-----------|---------|
| **MySQL** | Relational database |
| **Hibernate Dialect** | MySQL specific ORM configuration |

### Development Tools
- **ESLint** - Code quality & style checking (Frontend)
- **Spring DevTools** - Hot reload (Backend)

---

## Cấu trúc Dự án

```
360edu_Capstone/
├── frontend/                          # React + Vite Frontend Application
│   ├── src/
│   │   ├── components/               # Reusable UI components
│   │   │   ├── admin/               # Admin dashboard components
│   │   │   ├── auth/                # Authentication components
│   │   │   ├── common/              # Shared components (Header, Footer, etc.)
│   │   │   ├── teacher/             # Teacher-specific components
│   │   │   ├── payment/             # Payment related components
│   │   │   └── ui/                  # Base UI elements (Button, Input, Modal, etc.)
│   │   ├── pages/                   # Page components (Route pages)
│   │   │   ├── admin/               # Admin pages
│   │   │   ├── auth/                # Login/Register pages
│   │   │   ├── guest/               # Guest/public pages (Home, About)
│   │   │   ├── student/             # Student pages (Classes, Schedule, etc.)
│   │   │   ├── teacher/             # Teacher pages
│   │   │   ├── parent/              # Parent pages
│   │   │   └── NotFound.jsx         # 404 page
│   │   ├── layouts/                 # Layout wrapper components
│   │   │   ├── AuthLayout.jsx       # For login/register pages
│   │   │   ├── GuestLayout.jsx      # For public pages
│   │   │   ├── AdminLayout.jsx      # For admin dashboard
│   │   │   ├── TeacherLayout.jsx    # For teacher dashboard
│   │   │   └── ParentLayout.jsx     # For parent dashboard
│   │   ├── context/                 # React Context (Global state)
│   │   │   ├── AuthContext.jsx      # User authentication state
│   │   │   ├── ThemeContext.jsx     # Dark/light mode
│   │   │   ├── LanguageContext.jsx  # i18n language selection
│   │   │   ├── SidebarContext.jsx   # Sidebar state
│   │   │   └── NotificationContext.jsx  # Global notifications
│   │   ├── services/                # API service layer
│   │   │   ├── http.js             # Axios instance configuration
│   │   │   ├── auth/               # Authentication API calls
│   │   │   ├── user/               # User management APIs
│   │   │   ├── class/              # Class management APIs
│   │   │   ├── course/             # Course APIs
│   │   │   ├── student/            # Student APIs
│   │   │   ├── teacher/            # Teacher APIs
│   │   │   ├── attendance/         # Attendance APIs
│   │   │   ├── payment/            # Payment APIs
│   │   │   ├── schedule/           # Schedule APIs
│   │   │   ├── notification/       # Notification APIs
│   │   │   └── [other services]/   # Additional service modules
│   │   ├── config/                  # Configuration files
│   │   │   ├── api.endpoints.js    # All API endpoint definitions
│   │   │   └── axios.config.js     # Axios configuration
│   │   ├── hooks/                   # Custom React hooks
│   │   │   ├── useAuth.js          # Auth state hook
│   │   │   ├── useFetch.js         # Data fetching hook
│   │   │   ├── use-notification.js # Notification hook
│   │   │   └── useDebounce.js      # Debounce hook
│   │   ├── utils/                   # Utility functions
│   │   │   ├── RouteGuards.jsx     # Route protection logic
│   │   │   ├── date-helpers.js     # Date formatting utilities
│   │   │   ├── validators.js       # Form validation functions
│   │   │   └── [other utils]/      # Additional utilities
│   │   ├── helper/                  # Helper functions
│   │   │   ├── formatters.js       # Data formatting
│   │   │   └── schedule-conflicts.js # Schedule validation
│   │   ├── App.jsx                  # Root component
│   │   └── main.jsx                 # Entry point
│   ├── index.html                   # HTML template
│   ├── vite.config.js              # Vite configuration
│   ├── tailwind.config.js          # TailwindCSS configuration
│   ├── package.json                # Dependencies
│   └── eslint.config.js            # ESLint rules
│
├── backend/                          # Spring Boot Java Backend
│   ├── src/main/java/fpt/capstone/edu360managementsystem/
│   │   ├── controller/              # REST API Controllers
│   │   │   ├── AuthController      # Authentication endpoints
│   │   │   ├── UserController      # User management endpoints
│   │   │   ├── ClassController     # Class management endpoints
│   │   │   ├── TeacherController   # Teacher endpoints
│   │   │   ├── StudentClassController  # Student class enrollment
│   │   │   ├── AttendanceController    # Attendance tracking
│   │   │   ├── PaymentController      # Payment processing
│   │   │   ├── NewsController         # News/announcements
│   │   │   ├── NotificationController # Notifications
│   │   │   └── [other controllers]/   # Additional endpoints
│   │   │
│   │   ├── service/                 # Business Logic Layer
│   │   │   ├── AuthService & AuthServiceImpl  # Auth logic
│   │   │   ├── UserService         # User management logic
│   │   │   ├── ClassService        # Class operations
│   │   │   ├── TeacherService      # Teacher operations
│   │   │   ├── StudentProfileService # Student data
│   │   │   ├── AttendanceService   # Attendance operations
│   │   │   ├── PaymentService      # Payment processing logic
│   │   │   ├── EmailService        # Email sending
│   │   │   ├── CloudinaryService   # Image storage
│   │   │   ├── GoogleAuthService   # Google OAuth
│   │   │   └── [other services]/   # Additional business logic
│   │   │
│   │   ├── repository/              # Data Access Layer (Spring Data JPA)
│   │   │   ├── UserRepository      # User queries
│   │   │   ├── ClassRepository     # Class queries
│   │   │   ├── TeacherRepository   # Teacher queries
│   │   │   ├── StudentRepository   # Student queries
│   │   │   ├── AttendanceRepository    # Attendance queries
│   │   │   ├── PaymentRepository       # Payment queries
│   │   │   └── [other repositories]/   # Additional data access
│   │   │
│   │   ├── entity/                  # JPA Entity classes
│   │   │   ├── User.java           # Base user entity
│   │   │   ├── Student.java        # Student entity
│   │   │   ├── Teacher.java        # Teacher entity
│   │   │   ├── Clazz.java          # Class entity
│   │   │   ├── Course.java         # Course entity
│   │   │   ├── Subject.java        # Subject entity
│   │   │   ├── ClassSchedule.java  # Schedule entity
│   │   │   ├── Attendance.java     # Attendance record
│   │   │   ├── Payment.java        # Payment record
│   │   │   ├── Notification.java   # Notification entity
│   │   │   ├── News.java           # News/announcement entity
│   │   │   ├── Role.java           # User role entity
│   │   │   └── [other entities]/   # Additional entities
│   │   │
│   │   ├── dto/                     # Data Transfer Objects
│   │   │   ├── request/            # Request DTOs (API input)
│   │   │   │   ├── LoginRequest.java
│   │   │   │   ├── RegisterRequest.java
│   │   │   │   ├── UserRequest.java
│   │   │   │   └── [other requests]/
│   │   │   └── response/           # Response DTOs (API output)
│   │   │       ├── UserResponse.java
│   │   │       ├── AuthResponse.java
│   │   │       └── [other responses]/
│   │   │
│   │   ├── mapper/                  # MapStruct mappers (Entity ↔ DTO)
│   │   │   ├── UserMapper.java
│   │   │   ├── ClassMapper.java
│   │   │   ├── TeacherMapper.java
│   │   │   └── [other mappers]/
│   │   │
│   │   ├── security/                # Security configuration
│   │   │   ├── jwt/                # JWT utilities
│   │   │   │   └── JwtUtils.java  # Token generation/validation
│   │   │   ├── UserDetailsImpl.java # Custom UserDetails
│   │   │   └── UserDetailsServiceImpl.java  # User loading
│   │   │
│   │   ├── config/                  # Configuration classes
│   │   │   ├── CorsConfig.java     # CORS settings
│   │   │   ├── FileUploadConfig.java   # File upload configuration
│   │   │   ├── DatabaseMigrationConfig.java # DB setup
│   │   │   └── EnvLoader.java      # Environment variables
│   │   │
│   │   ├── exception/               # Custom exceptions
│   │   │   ├── ResourceNotFoundException.java
│   │   │   ├── AuthenticationException.java
│   │   │   └── [other exceptions]/
│   │   │
│   │   ├── enums/                   # Enumeration classes
│   │   │   ├── UserRole.java       # User roles
│   │   │   ├── PaymentStatus.java  # Payment status
│   │   │   └── [other enums]/
│   │   │
│   │   ├── scheduler/               # Scheduled tasks
│   │   │   └── AdminSchedulerController.java # Scheduled operations
│   │   │
│   │   ├── util/                    # Utility classes
│   │   │   ├── EmailUtil.java
│   │   │   ├── FileUtil.java
│   │   │   └── [other utilities]/
│   │   │
│   │   └── Edu360ManagementSystemApplication.java  # Main entry point
│   │
│   ├── src/main/resources/
│   │   └── application.properties   # Spring Boot configuration
│   │
│   ├── src/test/                    # Unit & Integration tests
│   │   ├── java/fpt/capstone/...
│   │   │   ├── controller/         # Controller tests
│   │   │   ├── service/            # Service tests
│   │   │   └── testbuilder/        # Test data builders
│   │   └── resources/
│   │       ├── application-test.properties
│   │       └── application-test-mysql.properties
│   │
│   ├── pom.xml                      # Maven dependencies
│   ├── mvnw & mvnw.cmd             # Maven wrapper
│   └── uploads/                     # File uploads directory
│       ├── avatars/                # User avatars
│       ├── materials/              # Course materials
│       └── news-images/            # News images
│
└── database/                         # Database schema & scripts
    └── new_360edu_verend.sql       # MySQL database schema

```

---

## Kiến trúc Hệ thống

```
┌─────────────────────────────────────────────────────────────────┐
│                     Frontend (React + Vite)                     │
├─────────────────────────────────────────────────────────────────┤
│  Pages (Route Components)                                        │
│  ├── Auth Pages (Login, Register)                               │
│  ├── Admin Dashboard Pages                                       │
│  ├── Student Pages (Classes, Schedule, Attendance, etc)         │
│  ├── Teacher Pages (Course, Materials, Attendance)              │
│  └── Parent Pages (Monitor children, payments)                  │
│                                                                  │
│  Context (Global State Management)                              │
│  ├── AuthContext (User login state)                             │
│  ├── ThemeContext (Dark mode)                                   │
│  ├── LanguageContext (i18n)                                     │
│  └── NotificationContext (Global alerts)                        │
│                                                                  │
│  Services (API Layer)                                           │
│  └── Axios HTTP client → API calls                              │
└─────────────────────────────────────────────────────────────────┘
                              ↓ HTTP/HTTPS
                    (Axios intercepts JWT token)
┌─────────────────────────────────────────────────────────────────┐
│              Backend (Spring Boot REST API)                      │
├─────────────────────────────────────────────────────────────────┤
│  Controllers (API Endpoints)                                     │
│  ├── @RestController endpoints                                   │
│  └── Request/Response DTOs                                       │
│                                                  ↓                │
│  Security Filter Chain                                           │
│  ├── Validate JWT token from HTTP Cookie                         │
│  ├── Load user details from token                                │
│  └── Attach to SecurityContext                                   │
│                                                  ↓                │
│  Service Layer (Business Logic)                                  │
│  ├── Validate input data                                         │
│  ├── Execute business rules                                      │
│  ├── Call repositories for DB operations                         │
│  └── Handle external services (Email, Cloudinary, etc)           │
│                                                  ↓                │
│  Repository Layer (Data Access)                                  │
│  ├── Spring Data JPA interface                                   │
│  └── Query methods or custom @Query                              │
│                                                  ↓                │
│  Entities (Domain Model)                                         │
│  └── JPA annotated classes mapping to DB tables                  │
│                                                  ↓                │
│  Exception Handling                                              │
│  ├── GlobalExceptionHandler                                      │
│  └── Return appropriate HTTP status + error message              │
└─────────────────────────────────────────────────────────────────┘
                              ↓ JDBC
┌─────────────────────────────────────────────────────────────────┐
│              Database (MySQL)                                    │
├─────────────────────────────────────────────────────────────────┤
│  Tables (30+ entities)                                           │
│  ├── Users (Student, Teacher, Admin, Parent)                    │
│  ├── Classes & Enrollment                                        │
│  ├── Courses & Materials                                         │
│  ├── Schedules & Attendance                                      │
│  ├── Payments & Invoices                                         │
│  ├── Notifications                                               │
│  └── ... and more                                                │
└─────────────────────────────────────────────────────────────────┘
```

---

## Luồng Dữ liệu

### 1. **Authentication Flow (Đăng nhập)**

```
User submits login form
    ↓
Frontend calls POST /auth/login (username + password)
    ↓
Backend:
  ├── Validate credentials against DB
  ├── Generate JWT token
  └── Set HTTP-Only Secure Cookie with JWT
    ↓
Frontend receives response with user data
    ↓
AuthContext saves user state
    ↓
Browser automatically includes JWT cookie in subsequent requests
    ↓
User can access protected pages
```

### 2. **Class Enrollment Flow (Đăng ký lớp)**

```
Student views available classes
    ↓
Frontend calls GET /classes (list)
    ↓
Backend fetches from ClassRepository
    ↓
Frontend displays class list
    ↓
Student selects a class and clicks "Enroll"
    ↓
Frontend calls POST /enrollments
    ↓
Backend:
  ├── Validate student exists
  ├── Validate class exists & has capacity
  ├── Create ClassEnrollment record
  └── Update class enrollment count
    ↓
Frontend updates UI and shows success
    ↓
Notification sent to parent & teacher
```

### 3. **Payment Processing Flow (Thanh toán)**

```
Student/Parent initiates payment
    ↓
Frontend calls GET /payments/{id}/qr
    ↓
Backend:
  ├── Fetch payment details
  ├── Generate VietQR code using Cloudinary
  └── Return QR image URL
    ↓
Frontend displays QR code
    ↓
User scans & transfers money via banking app
    ↓
Backend receives payment confirmation (webhook)
    ↓
Backend:
  ├── Verify payment amount & student
  ├── Update payment status to PAID
  └── Send confirmation email
    ↓
Frontend shows payment confirmation
```

### 4. **Attendance Marking Flow (Điểm danh)**

```
Teacher logs into dashboard
    ↓
Teacher navigates to Attendance page
    ↓
Frontend calls GET /attendance/session/{sessionId}
    ↓
Backend fetches students enrolled in that session
    ↓
Frontend displays student list with checkboxes
    ↓
Teacher checks attendance and clicks "Save"
    ↓
Frontend calls POST /attendance/session/{sessionId}
    ↓
Backend:
  ├── Validate teacher owns the session
  ├── Save attendance records
  └── Trigger attendance notification to parents
    ↓
Frontend shows confirmation
```

### 5. **Material Upload Flow (Tải tài liệu)**

```
Teacher prepares materials
    ↓
Teacher clicks "Upload Material"
    ↓
Frontend shows upload form
    ↓
Teacher selects files & enters metadata
    ↓
Frontend uploads file to backend
    ↓
Backend:
  ├── Validate file type & size
  ├── Save file to `/uploads/materials/{sessionId}/`
  ├── Create LessonMaterial/SessionMaterial record in DB
  └── Generate Cloudinary URL for file
    ↓
Frontend updates material list
    ↓
Students can download materials
```

---

## Các Module Chính

### ** Authentication & Authorization**
- JWT-based authentication with HTTP-Only cookies
- Spring Security with custom UserDetails
- Role-based access control (ADMIN, TEACHER, STUDENT, PARENT)
- Google OAuth integration (optional)
- Email verification for registration
- Password reset functionality

### ** User Management**
- Multiple user types: Student, Teacher, Admin, Parent
- User profiles with avatars (stored on Cloudinary)
- Teacher credentials & qualifications
- Student academic history
- Role assignment & permissions

### ** Class & Course Management**
- Create and manage classes
- Define courses with chapters & lessons
- Assign teachers to classes
- Student enrollment with capacity limits
- Course prerequisites & sequencing

### ** Scheduling**
- Create class schedules & time slots
- View schedule by student/teacher
- Schedule conflict detection
- Session management within classes

### ** Attendance Tracking**
- Mark attendance for classes & sessions
- View attendance reports
- Attendance statistics by student/class
- Parent notifications for absent students

### ** Payment Management**
- Create invoices for tuition fees
- Generate VietQR codes for payments
- Payment status tracking
- Payment history & receipts
- Email confirmations

### ** News & Announcements**
- Publish news/announcements
- Rich text editor for content
- Image uploads
- Target announcements to specific roles
- View statistics (likes, views)

### ** Notifications**
- Push notifications for key events
- Email notifications
- Notification preferences
- Real-time notification updates

### ** Reports & Analytics**
- Class enrollment reports
- Student performance reports
- Teacher workload analysis
- Payment/financial reports
- Attendance trends

### ** Material Management**
- Course lesson materials
- Session-specific materials
- File upload & download
- Material organization by courses/sessions

---

## Hướng dẫn Cài đặt

### **Requirements**

- **Java** 17+
- **Node.js** 18+
- **MySQL** 8.0+
- **Git**

### **1. Clone Repository**

```bash
git clone <repository-url>
cd 360edu_Capstone
```

### **2. Setup Database**

```bash
# Create MySQL database
mysql -u root -p

# In MySQL console:
CREATE DATABASE edu360;

# Import schema
mysql -u root -p edu360 < database/new_360edu_verend.sql
```

### **3. Backend Setup**

```bash
cd backend

# Create .env file with configuration
# Copy example from CASSO_SETUP.md or create with:
# DB_URL=jdbc:mysql://localhost:3306/edu360
# DB_USERNAME=root
# DB_PASSWORD=your_password
# JWT_SECRET=your_secret_key_very_long
# JWT_EXPIRATION=86400000
# MAIL_HOST=smtp.gmail.com
# MAIL_PORT=587
# MAIL_USERNAME=your_email@gmail.com
# MAIL_PASSWORD=your_app_password
# ... (see CASSO_SETUP.md for all variables)

# Install/Build
./mvnw clean install

# Or for Windows:
mvnw.cmd clean install
```

### **4. Frontend Setup**

```bash
cd frontend

# Install dependencies
npm install

# Create .env file (if needed):
# VITE_API_BASE_URL=http://localhost:8080/api
```

---

## Chạy Ứng dụng

### **Backend (Terminal 1)**

```bash
cd backend
./mvnw spring-boot:run

# Backend will run on: http://localhost:8080
# API Docs: http://localhost:8080/swagger-ui.html
```

### **Frontend (Terminal 2)**

```bash
cd frontend
npm run dev

# Frontend will run on: http://localhost:5173
# Open browser: http://localhost:5173
```

### **Database**

Make sure MySQL is running:

```bash
# On Windows (if using MySQL service)
# Service should be running

# On Mac/Linux
mysql.server start

# Or using Docker
docker run --name mysql-360 -e MYSQL_ROOT_PASSWORD=root -e MYSQL_DATABASE=edu360 -p 3306:3306 -d mysql:latest
```

---

## Kết nối API

### **API Base URL**
```
http://localhost:8080/api
```

### **Authentication**
- All requests automatically include JWT token from HTTP-Only cookie
- No manual header needed (handled by Spring Security)
- Login returns user data in response body

### **Example Request (from Frontend)**

```javascript
// Service example (using Axios)
import axios from '@/config/axios.config';

// GET request
const getClasses = async () => {
  const response = await axios.get('/classes');
  return response.data;
};

// POST request
const enrollClass = async (classId) => {
  const response = await axios.post('/enrollments', {
    classId: classId
  });
  return response.data;
};

// PUT request
const updateProfile = async (userId, data) => {
  const response = await axios.put(`/users/${userId}`, data);
  return response.data;
};

// DELETE request
const deleteNews = async (newsId) => {
  const response = await axios.delete(`/news/${newsId}`);
  return response.data;
};
```

### **Main API Endpoints** (see `frontend/src/config/api.endpoints.js` for complete list)

```
Authentication
  POST   /auth/login
  POST   /auth/register
  POST   /auth/logout
  GET    /auth/me
  POST   /auth/refresh

Users
  GET    /users
  GET    /users/{id}
  PUT    /users/{id}
  DELETE /users/{id}

Classes
  GET    /classes
  GET    /classes/{id}
  POST   /classes
  PUT    /classes/{id}
  DELETE /classes/{id}

Courses
  GET    /courses
  GET    /courses/{id}
  POST   /courses
  PUT    /courses/{id}

Schedule
  GET    /schedule
  GET    /schedule/{id}
  POST   /schedule
  PUT    /schedule/{id}

Attendance
  GET    /attendance
  POST   /attendance/session/{sessionId}
  GET    /attendance/reports

Payments
  GET    /payments
  GET    /payments/{id}
  POST   /payments
  GET    /payments/{id}/qr

News
  GET    /news
  GET    /news/{id}
  POST   /news
  PUT    /news/{id}
  DELETE /news/{id}

Notifications
  GET    /notifications
  GET    /notifications/unread
  POST   /notifications/{id}/read

Reports
  GET    /reports/enrollment
  GET    /reports/attendance
  GET    /reports/payments
```

---

## Key Features Overview

| Feature | Frontend | Backend | Database |
|---------|----------|---------|----------|
| User Management | Yes | Yes | Yes |
| Authentication | Yes | Yes | Yes |
| Class Management | Yes | Yes | Yes |
| Enrollment | Yes | Yes | Yes |
| Schedule | Yes | Yes | Yes |
| Attendance | Yes | Yes | Yes |
| Payment | Yes | Yes | Yes |
| Materials | Yes | Yes | Yes |
| Notifications | Yes | Yes | Yes |
| Reports | Yes | Yes | Yes |

---

## Technology Highlights

### **Why These Technologies?**

1. **React + Vite**: Fast development with instant HMR, modern bundling
2. **Spring Boot**: Enterprise-grade framework, vast ecosystem, production-ready
3. **JWT + HTTP-Only Cookies**: Secure authentication without localStorage vulnerabilities
4. **TailwindCSS**: Rapid UI development with utility-first approach
5. **MySQL**: Relational data with strong consistency guarantees
6. **Cloudinary**: CDN-backed image storage, automatic optimization

### **Security Features**

- HTTPS/TLS encryption (configured for production)
- HTTP-Only Secure Cookies for JWT
- CORS configuration for cross-origin requests
- Spring Security with role-based access control
- Input validation on both frontend & backend
- Password hashing (BCrypt)
- Email verification for registration
- Rate limiting on sensitive endpoints
- SQL injection prevention (Spring Data JPA)

---

## Project Statistics

- **Frontend**: ~15 page components + 20+ UI components
- **Backend**: ~30 controllers, 35+ services, 30+ entities
- **Database**: 30+ tables with complex relationships
- **API Endpoints**: 100+ REST endpoints
- **Lines of Code**: 10,000+ Java + 8,000+ JavaScript

---

## Team

FPT University - Capstone Project  
**Academic Year**: 2024-2025

---

## Next Steps

1. Complete .env configuration
2. Run database migrations
3. Start backend server
4. Start frontend dev server
5. Open http://localhost:5173 in browser
6. Login with test credentials (see database seed data)

For detailed setup: see `backend/CASSO_SETUP.md`
