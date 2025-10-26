# LankaJobsHub.com
A Web-based Recruitment Company System manages job postings, applications, company profiles, and candidate profiles. It connects job seekers with employers.

## 🚀 Quick Start

### Prerequisites
- Java JDK 17 or higher
- Maven 3.6 or higher
- Git

### Installation & Setup

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd LankaJobsHub.com
   ```

2. **Build the project**
   ```bash
   mvn clean install
   ```

3. **Run the application**
   ```bash
   mvn spring-boot:run
   ```

4. **Access the application**
   - Open your browser and go to: `http://localhost:8080/lankajobshub`
   - Test endpoint: `http://localhost:8080/lankajobshub/test`

## 🏗️ Project Structure

```
src/
├── main/
│   ├── java/com/lankajobshub/
│   │   ├── config/          # Configuration classes
│   │   ├── controller/      # Controllers (MVC + JSON endpoints)
│   │   ├── model/           # Entity classes
│   │   ├── repository/      # Data access layer
│   │   ├── service/         # Business logic
│   │   └── LankaJobsHubApplication.java
│   ├── resources/
│   │   └── application.properties
│   └── webapp/
│       └── WEB-INF/
│           └── views/       # JSP pages
└── test/                    # Test files
```

## 🎯 Six Major Functions

1. **Job Post Approvals** (Recruitment Manager)
2. **Candidate Interview Schedules** (HR Assistant)
3. **User Accounts** (IT Officer/Admin)
4. **Employer Company Profiles** (Client Relations Executive)
5. **Profile & Applications** (Job Seeker)
6. **Job Postings** (Company Hiring Manager)

## 🛠️ Technology Stack

- **Backend**: Java Spring Boot 3.2.0
- **Frontend**: JSP with Tailwind CSS (JSTL)
- **Database**: MySQL 8 (Hibernate/JPA)
- **Styling**: Tailwind CSS
- **Authentication**: Email/password (BCrypt)
- **File Storage**: Local storage (2MB limit for resumes)

## 📋 Current Status

✅ **COMPLETED:**
- Full Spring Boot application with major features implemented
- Hierarchical User Role System with account creation restrictions
- Database Models (User, Job, Company, JobApplication)
- CRUD Operations for all entities
- Analytics Dashboard with charts and periodic refresh
- File Upload System for resumes and profile photos
- Role-based Access Control with proper permissions
- Sample Data Initialization with 15+ test accounts
- Modern UI/UX with Tailwind CSS and responsive design

### 🎯 **Implemented Features:**

#### **1. User Management System**
- Hierarchical role-based account creation
- User profile management with resume/photo upload
- Role-specific permissions and restrictions
- Session management and authentication

#### **2. Job Management System**
- Complete job posting workflow
- Job search and filtering
- Job status management
- Company-specific job listings
- Company selection on post (management users)

#### **3. Application Management**
- Job application submission
- Application status tracking
- Application review and processing
- Role-based application access

#### **4. Analytics & Reporting**
- Interactive dashboard with charts
- Role-specific analytics
- Performance metrics and KPIs
- Periodic refresh (no live sockets)

#### **5. File Management**
- Resume upload and storage
- Profile photo management
- File validation and security

#### **6. User Roles & Permissions**
- **ADMIN (IT Officer)**: Full system access, can create Client Relations Executives
- **CLIENT_RELATIONS_EXECUTIVE**: Company management (create/delete companies), can create Company Hiring Managers
- **COMPANY_HIRING_MANAGER**: Job posting, can create Recruitment Managers
- **RECRUITMENT_MANAGER**: Recruitment oversight, can create HR Assistants
- **HR_ASSISTANT**: Application processing
- **JOB_SEEKER**: Self-registration, job applications

### 🚀 **Ready for Production:**
- All stakeholder requirements fulfilled
- Complete user workflow implemented
- Modern, responsive UI
- Clear error handling for login and forms
- Sensible defaults and security configuration

## 🔧 Configuration

The application uses the following default configuration:
- **Port**: 8080
- **Context Path**: /lankajobshub
- **Database**: MySQL (schema `LankaJobsHub.com`)
- **File Upload**: 2MB limit
- **Upload Directory**: ./uploads/
- **Hibernate DDL**: `spring.jpa.hibernate.ddl-auto=update`
- **Open Session In View**: `spring.jpa.open-in-view=true` (to render lazy fields in JSP)
- **SQL init**: disabled (no schema.sql/data.sql auto-run)

## 🗄️ MySQL Database Setup

### Prerequisites
- MySQL Server 8.0 or higher installed and running
- MySQL user with database creation privileges

### Setup Steps

1. **Create MySQL Database**
   ```bash
   mysql -u Root -p
   ```
   Enter your password (admin123) when prompted, then:
   ```sql
   CREATE DATABASE IF NOT EXISTS `LankaJobsHub.com`;
   ```

2. **Database Configuration**
   The application is configured to use MySQL with the following settings in `application.properties`:
   ```properties
   spring.datasource.url=jdbc:mysql://localhost:3306/LankaJobsHub.com?createDatabaseIfNotExist=true&useSSL=false&allowPublicKeyRetrieval=true
   spring.datasource.username=Root
   spring.datasource.password=admin123
   spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver
   spring.jpa.database-platform=org.hibernate.dialect.MySQL8Dialect
   ```

3. **Initialize Database Schema**
   - Let Hibernate create/update tables automatically (default `spring.jpa.hibernate.ddl-auto=update`).
   - If needed, you can run `schema.sql` manually.

4. **Seed Data / Admin Account**
   - On startup, the app ensures an admin user exists:
     - Email: `admin@lankajobshub.com`
     - Password: `admin123`
     - Status/role are corrected if they drift.
   - Non-job-seeker accounts (except admin) are purged on startup. Demo jobs and one application are seeded if the jobs table is empty.

### Database Schema

The database includes the following tables with proper relationships:

- **users**: All user accounts with role-based access control
- **companies**: Company profiles with contact information
- **jobs**: Job listings with detailed requirements
- **candidates**: Extended profile for job seekers (linked to users)
- **job_applications**: Applications with status tracking
- **interviews**: Interview scheduling and feedback

File storage for CVs and profile photos is managed through file paths stored in the database, with actual files saved in the `./uploads/` directory.

## 🔐 Security Notes

- CSRF is enabled. All POST forms include the hidden CSRF token input.
- Login username parameter is `email`.

## 📝 Development Notes

- Optimized for desktop browsers
- Data stored in MySQL locally (see application.properties)
- File uploads stored locally under `./uploads/`

## 🌐 Key Endpoints

- Public
  - `GET /` home
  - `GET /jobs` list jobs; filters via query params
  - `GET /jobs/{id}` job detail
  - `GET /companies/{id}` company profile
- Authentication
  - `GET /users/login`, `POST /users/login`
  - `GET /users/register`, `POST /users/register` (JOB_SEEKER only)
  - `GET /users/logout`
- Dashboard
  - `GET /dashboard` role-based dashboard
- Jobs (authenticated)
  - `GET /jobs/post` show post form (management roles)
  - `POST /jobs/post` create job (requires company)
- Applications (authenticated)
  - `GET /applications/apply/{jobId}`
  - `POST /applications/apply/{jobId}`
- Companies
  - `GET /companies` manage (Client Relations Executive)
  - `POST /companies/create` (CRE)
  - `POST /companies/{id}/delete` (CRE)

## 🤝 Contributing

This is a group project for SE2030 PGNO 151 - Software Engineering Year 2 Semester 1 (2025).
