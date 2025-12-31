# 360EDU Capstone Project

Dự án quản lý trung tâm giáo dục 360EDU - FPT Capstone Project

## Cấu trúc dự án

```
360edu_Capstone/
├── frontend/          # React + Vite Frontend
├── backend/           # Spring Boot Backend  
└── database/          # Database Schema
```

## Frontend

- **Framework**: React + Vite
- **Styling**: TailwindCSS
- **Path**: `./frontend`

### Chạy Frontend

```bash
cd frontend
npm install
npm run dev
```

## Backend

- **Framework**: Spring Boot
- **Build Tool**: Maven
- **Path**: `./backend`

### Chạy Backend

```bash
cd backend
./mvnw spring-boot:run
```

## Database

- **Database**: MySQL
- **Schema File**: `./database/new_360edu_verend.sql`

### Import Database

```sql
mysql -u root -p < database/new_360edu_verend.sql
```

## Team

FPT University - Capstone Project
