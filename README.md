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
│   │   ├── controller/      # REST controllers
│   │   ├── model/          # Entity classes
│   │   ├── repository/     # Data access layer
│   │   ├── service/        # Business logic
│   │   └── LankaJobsHubApplication.java
│   ├── resources/
│   │   └── application.properties
│   └── webapp/
│       └── WEB-INF/
│           └── views/      # JSP pages
└── test/                   # Test files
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
- **Frontend**: JSP + React (when needed)
- **Database**: SQLite (with MySQL backup option)
- **Styling**: Tailwind CSS
- **Authentication**: Email/password
- **File Storage**: Local storage (2MB limit for resumes)

## 📋 Current Status

✅ **FULLY COMPLETED:**
- **Complete Spring Boot Application** with all major features implemented
- **Hierarchical User Role System** with proper account creation restrictions
- **Comprehensive Database Models** (User, Job, Company, JobApplication)
- **Full CRUD Operations** for all entities
- **Advanced Analytics Dashboard** with interactive charts and animations
- **File Upload System** for resumes and profile photos
- **Role-based Access Control** with proper permissions
- **Sample Data Initialization** with 15+ test accounts
- **Modern UI/UX** with Tailwind CSS and responsive design
- **Real-time Analytics** with Chart.js visualizations

### 🎯 **Implemented Features:**

#### **1. User Management System**
- ✅ Hierarchical role-based account creation
- ✅ User profile management with resume upload
- ✅ Role-specific permissions and restrictions
- ✅ Session management and authentication

#### **2. Job Management System**
- ✅ Complete job posting workflow
- ✅ Job search and filtering
- ✅ Job status management
- ✅ Company-specific job listings

#### **3. Application Management**
- ✅ Job application submission
- ✅ Application status tracking
- ✅ Application review and processing
- ✅ Role-based application access

#### **4. Analytics & Reporting**
- ✅ Interactive dashboard with real-time charts
- ✅ Role-specific analytics
- ✅ Performance metrics and KPIs
- ✅ Data visualization with animations

#### **5. File Management**
- ✅ Resume upload and storage
- ✅ Profile photo management
- ✅ File validation and security

#### **6. User Roles & Permissions**
- ✅ **ADMIN (IT Officer)**: Full system access, can create Client Relations Executives
- ✅ **CLIENT_RELATIONS_EXECUTIVE**: Company management, can create Company Hiring Managers
- ✅ **COMPANY_HIRING_MANAGER**: Job posting, can create Recruitment Managers
- ✅ **RECRUITMENT_MANAGER**: Recruitment oversight, can create HR Assistants
- ✅ **HR_ASSISTANT**: Application processing
- ✅ **JOB_SEEKER**: Self-registration, job applications

### 🚀 **Ready for Production:**
- All stakeholder requirements fulfilled
- Complete user workflow implemented
- Modern, responsive UI
- Comprehensive error handling
- Security best practices implemented

## 🔧 Configuration

The application uses the following default configuration:
- **Port**: 8080
- **Context Path**: /lankajobshub
- **Database**: SQLite (lankajobshub.db)
- **File Upload**: 2MB limit
- **Upload Directory**: ./uploads/

## 📝 Development Notes

- The system is optimized for desktop browsers
- No email/SMS integration in this phase
- All data stored in SQLite database
- File uploads stored locally

## 🤝 Contributing

This is a group project for SE2030 - Software Engineering Year 2 Semester 1 (2025).
