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

✅ **Completed:**
- Basic Spring Boot setup
- Maven configuration
- SQLite database configuration
- JSP setup with Tailwind CSS
- Basic entity models (User, Company)
- Home controller and landing page

🔄 **Next Steps:**
- Complete remaining entity models
- Implement repositories and services
- Create controllers for all functions
- Build JSP pages for each role
- Implement authentication system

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
