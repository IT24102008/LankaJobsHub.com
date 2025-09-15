# LankaJobsHub - Sample Data

This document describes the sample data that has been added to the LankaJobsHub application.

## 📊 **Sample Data Overview**

The application now includes comprehensive sample data for demonstration purposes:

### 👥 **Users (15 accounts)**
- **1 Admin (IT Officer)**: Full system access
- **3 Client Relations Executives**: Company representatives
- **3 Company Hiring Managers**: Hiring managers from different companies
- **2 Recruitment Managers**: Recruitment specialists
- **3 HR Assistants**: HR support staff
- **4 Job Seekers**: Individual applicants

### 🏢 **Companies (5 companies)**
- TechCorp Lanka (Colombo)
- Innovate Lanka (Kandy)
- Digital Solutions (Galle)
- Talent Hub (Colombo)
- Career Connect (Jaffna)

### 💼 **Jobs (8 positions)**
- Senior Software Engineer
- Frontend Developer
- DevOps Engineer
- UI/UX Designer
- Data Scientist
- Marketing Manager
- Product Manager
- Junior Developer

### 📝 **Applications (7 applications)**
- Various job applications from different candidates

## 🔐 **Login Credentials**

### **Admin Access**
- **Email**: admin@lankajobshub.com
- **Password**: admin123
- **Role**: System Administrator

### **Client Relations Executive Accounts**
- **Email**: cre@techcorp.lk
- **Password**: cre123
- **Role**: Client Relations Executive (TechCorp Lanka)

- **Email**: cre@innovate.lk
- **Password**: cre123
- **Role**: Client Relations Executive (Innovate Lanka)

- **Email**: cre@digital.lk
- **Password**: cre123
- **Role**: Client Relations Executive (Digital Solutions)

### **Company Hiring Manager Accounts**
- **Email**: hiring@techcorp.lk
- **Password**: hiring123
- **Role**: Company Hiring Manager (TechCorp Lanka)

- **Email**: hiring@innovate.lk
- **Password**: hiring123
- **Role**: Company Hiring Manager (Innovate Lanka)

- **Email**: hiring@digital.lk
- **Password**: hiring123
- **Role**: Company Hiring Manager (Digital Solutions)

### **Recruitment Manager Accounts**
- **Email**: recruitment@techcorp.lk
- **Password**: recruitment123
- **Role**: Recruitment Manager (TechCorp Lanka)

- **Email**: recruitment@innovate.lk
- **Password**: recruitment123
- **Role**: Recruitment Manager (Innovate Lanka)

### **HR Assistant Accounts**
- **Email**: hr@techcorp.lk
- **Password**: hr123
- **Role**: HR Assistant (TechCorp Lanka)

- **Email**: hr@innovate.lk
- **Password**: hr123
- **Role**: HR Assistant (Innovate Lanka)

- **Email**: hr@digital.lk
- **Password**: hr123
- **Role**: HR Assistant (Digital Solutions)

### **Job Seeker Accounts**
- **Email**: john.doe@email.com
- **Password**: user123
- **Role**: Job Seeker

- **Email**: jane.smith@email.com
- **Password**: user123
- **Role**: Job Seeker

- **Email**: mike.wilson@email.com
- **Password**: user123
- **Role**: Job Seeker

- **Email**: sarah.jones@email.com
- **Password**: user123
- **Role**: Job Seeker

## 🚀 **How Sample Data Works**

### **Automatic Initialization**
The sample data is automatically loaded when the application starts for the first time (when no users exist in the database). This is handled by the `DataInitializer` class.

### **Manual Initialization**
If you need to reset the data or add it manually, you can:

1. **Delete the database file**: `lankajobshub.db`
2. **Restart the application**: The data will be automatically recreated
3. **Or run the SQL script**: Use the `data.sql` file in the resources folder

## 🎯 **Testing Different User Roles**

### **As an Admin (IT Officer)**
- Access all system features
- Manage users and companies
- View all jobs and applications
- Approve/reject job postings
- **Create Client Relations Executive accounts**

### **As a Client Relations Executive**
- Manage company profiles and relationships
- Track hiring activity and company performance
- **Create Company Hiring Manager accounts**
- Monitor overall company recruitment success

### **As a Company Hiring Manager**
- Post new job openings
- View applications for your jobs
- Manage job status
- **Create Recruitment Manager accounts**

### **As a Recruitment Manager**
- Manage recruitment processes
- Review and shortlist candidates
- **Create HR Assistant accounts**
- Track recruitment performance

### **As an HR Assistant**
- Process job applications
- Schedule interviews
- Manage candidate communications
- Support recruitment workflow
- **No user creation permissions**

### **As a Job Seeker**
- Browse available jobs
- Apply for positions
- Track application status
- Update profile information
- **Self-registration only**

## 📈 **Sample Data Statistics**

- **Total Users**: 15
- **Total Companies**: 5
- **Total Jobs**: 8
- **Total Applications**: 7
- **Job Categories**: Technology, Design, Data Science, Marketing, Product Management
- **Locations**: Colombo, Kandy, Galle, Jaffna
- **Salary Range**: LKR 80,000 - 300,000

## 🔧 **Customizing Sample Data**

To modify the sample data:

1. **Edit DataInitializer.java**: Modify the `createSampleUsers()`, `createSampleCompanies()`, etc. methods
2. **Edit data.sql**: Modify the SQL script for manual insertion
3. **Restart the application**: Changes will take effect on next startup

## 📝 **Notes**

- All passwords are encrypted using BCrypt
- Sample data is only loaded if no users exist in the database
- You can safely delete the database file to reset to sample data
- The data includes realistic job descriptions, requirements, and salary ranges for the Sri Lankan market

## 🔐 **Hierarchical User Creation System**

### **Role-Based Account Creation**
The system implements a strict hierarchical user creation system:

1. **IT Officer (Admin)** → Creates **Client Relations Executive** accounts
2. **Client Relations Executive** → Creates **Company Hiring Manager** accounts  
3. **Company Hiring Manager** → Creates **Recruitment Manager** accounts
4. **Recruitment Manager** → Creates **HR Assistant** accounts
5. **HR Assistant** → No creation permissions
6. **Job Seeker** → Self-registration only

### **Security Features**
- Only authorized roles can create user accounts
- Public registration is restricted to Job Seekers only
- Role hierarchy is enforced at both frontend and backend
- Clear visual indicators show creation permissions

### **Testing the Hierarchy**
1. Login as Admin → Create Client Relations Executive
2. Login as Client Relations Executive → Create Company Hiring Manager
3. Login as Company Hiring Manager → Create Recruitment Manager
4. Login as Recruitment Manager → Create HR Assistant
5. Try to create unauthorized roles → System will prevent it

## 🎉 **Ready to Test!**

With this sample data, you can now:
- Test all user roles and permissions
- Explore the job posting and application workflow
- Demonstrate the system's capabilities
- Showcase the user interface and features
- **Test the hierarchical user creation system**

The application is now ready for full demonstration and testing!
