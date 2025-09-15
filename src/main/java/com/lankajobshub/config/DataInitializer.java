package com.lankajobshub.config;

import com.lankajobshub.model.*;
import com.lankajobshub.service.UserService;
import com.lankajobshub.service.JobService;
import com.lankajobshub.service.JobApplicationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.Arrays;
import java.util.List;
import java.util.ArrayList;

@Component
public class DataInitializer implements CommandLineRunner {

    @Autowired
    private UserService userService;

    @Autowired
    private JobService jobService;

    @Autowired
    private JobApplicationService applicationService;

    private PasswordEncoder passwordEncoder;

    public DataInitializer(UserService userService, JobService jobService, JobApplicationService applicationService, PasswordEncoder passwordEncoder) {
        this.userService = userService;
        this.jobService = jobService;
        this.applicationService = applicationService;
        this.passwordEncoder = passwordEncoder;
    }

    @Override
    public void run(String... args) throws Exception {
        // Only initialize if no users exist
        if (userService.findByEmail("admin@lankajobshub.com").isEmpty()) {
            initializeSampleData();
        }
    }

    private void initializeSampleData() {
        System.out.println("Initializing sample data...");

        // Create sample users
        List<User> users = createSampleUsers();
        for (User user : users) {
            userService.registerUser(user);
        }

        // Create sample jobs (without companies for now)
        List<Job> jobs = createSampleJobs(users, new ArrayList<>());
        for (Job job : jobs) {
            Job createdJob = jobService.createJob(job, job.getPostedBy().getId());
            // Make the job active for demo purposes
            jobService.changeJobStatus(createdJob.getId(), JobStatus.ACTIVE);
            // Update the job to be active
            createdJob.setActive(true);
        }

        // Create sample applications
        List<JobApplication> applications = createSampleApplications(jobs, users);
        for (JobApplication application : applications) {
            applicationService.createApplication(
                application.getJob().getId(), 
                application.getApplicant().getId(),
                application.getCoverLetter(),
                application.getAdditionalNotes()
            );
        }

        System.out.println("Sample data initialized successfully!");
    }

    private List<User> createSampleUsers() {
        return Arrays.asList(
            // Admin user (IT Officer)
            createUser("admin@lankajobshub.com", "admin123", UserRole.ADMIN, "IT Officer"),
            
            // Client Relations Executive users
            createUser("cre@techcorp.lk", "cre123", UserRole.CLIENT_RELATIONS_EXECUTIVE, "Client Relations - TechCorp"),
            createUser("cre@innovate.lk", "cre123", UserRole.CLIENT_RELATIONS_EXECUTIVE, "Client Relations - Innovate Lanka"),
            createUser("cre@digital.lk", "cre123", UserRole.CLIENT_RELATIONS_EXECUTIVE, "Client Relations - Digital Solutions"),
            
            // Company Hiring Manager users
            createUser("hiring@techcorp.lk", "hiring123", UserRole.COMPANY_HIRING_MANAGER, "Hiring Manager - TechCorp"),
            createUser("hiring@innovate.lk", "hiring123", UserRole.COMPANY_HIRING_MANAGER, "Hiring Manager - Innovate Lanka"),
            createUser("hiring@digital.lk", "hiring123", UserRole.COMPANY_HIRING_MANAGER, "Hiring Manager - Digital Solutions"),
            
            // Recruitment Manager users
            createUser("recruitment@techcorp.lk", "recruitment123", UserRole.RECRUITMENT_MANAGER, "Recruitment Manager - TechCorp"),
            createUser("recruitment@innovate.lk", "recruitment123", UserRole.RECRUITMENT_MANAGER, "Recruitment Manager - Innovate Lanka"),
            
            // HR Assistant users
            createUser("hr@techcorp.lk", "hr123", UserRole.HR_ASSISTANT, "HR Assistant - TechCorp"),
            createUser("hr@innovate.lk", "hr123", UserRole.HR_ASSISTANT, "HR Assistant - Innovate Lanka"),
            createUser("hr@digital.lk", "hr123", UserRole.HR_ASSISTANT, "HR Assistant - Digital Solutions"),
            
            // Job seeker users
            createUser("john.doe@email.com", "user123", UserRole.JOB_SEEKER, "John Doe"),
            createUser("jane.smith@email.com", "user123", UserRole.JOB_SEEKER, "Jane Smith"),
            createUser("mike.wilson@email.com", "user123", UserRole.JOB_SEEKER, "Mike Wilson"),
            createUser("sarah.jones@email.com", "user123", UserRole.JOB_SEEKER, "Sarah Jones")
        );
    }

    private User createUser(String email, String password, UserRole role, String name) {
        User user = new User();
        user.setEmail(email);
        user.setPassword(passwordEncoder.encode(password));
        user.setRole(role);
        user.setStatus(UserStatus.ACTIVE);
        user.setCreatedDate(LocalDateTime.now());
        return user;
    }

    // Company methods removed - using dummy companies for now

    private List<Job> createSampleJobs(List<User> users, List<Company> companies) {
        User techCorpHr = users.stream().filter(u -> u.getEmail().equals("hr@techcorp.lk")).findFirst().orElse(users.get(1));
        User innovateHr = users.stream().filter(u -> u.getEmail().equals("hr@innovate.lk")).findFirst().orElse(users.get(2));
        User digitalHr = users.stream().filter(u -> u.getEmail().equals("hr@digital.lk")).findFirst().orElse(users.get(3));
        
        // Create dummy companies for now
        Company techCorp = new Company();
        techCorp.setName("TechCorp Lanka");
        Company innovate = new Company();
        innovate.setName("Innovate Lanka");
        Company digital = new Company();
        digital.setName("Digital Solutions");

        return Arrays.asList(
            createJob("Senior Software Engineer", 
                     "We are looking for an experienced software engineer to join our development team.",
                     "Java, Spring Boot, React, PostgreSQL, 5+ years experience",
                     "Develop and maintain web applications, code review, mentor junior developers",
                     JobType.FULL_TIME, ExperienceLevel.SENIOR, 
                     new BigDecimal("150000"), new BigDecimal("250000"),
                     "Colombo", "Technology", techCorp, techCorpHr, JobStatus.ACTIVE),
            
            createJob("Frontend Developer", 
                     "Join our frontend team to create amazing user experiences.",
                     "React, TypeScript, CSS, HTML, 3+ years experience",
                     "Build responsive web interfaces, optimize performance, collaborate with designers",
                     JobType.FULL_TIME, ExperienceLevel.MID_LEVEL, 
                     new BigDecimal("120000"), new BigDecimal("180000"),
                     "Colombo", "Technology", techCorp, techCorpHr, JobStatus.ACTIVE),
            
            createJob("DevOps Engineer", 
                     "Help us build and maintain our cloud infrastructure.",
                     "AWS, Docker, Kubernetes, CI/CD, 4+ years experience",
                     "Manage cloud infrastructure, automate deployments, monitor system performance",
                     JobType.FULL_TIME, ExperienceLevel.SENIOR, 
                     new BigDecimal("180000"), new BigDecimal("280000"),
                     "Kandy", "Technology", innovate, innovateHr, JobStatus.ACTIVE),
            
            createJob("UI/UX Designer", 
                     "Create beautiful and intuitive user interfaces for our products.",
                     "Figma, Adobe Creative Suite, user research, 3+ years experience",
                     "Design user interfaces, conduct user research, create design systems",
                     JobType.FULL_TIME, ExperienceLevel.MID_LEVEL, 
                     new BigDecimal("100000"), new BigDecimal("150000"),
                     "Galle", "Design", digital, digitalHr, JobStatus.ACTIVE),
            
            createJob("Data Scientist", 
                     "Join our data team to extract insights from large datasets.",
                     "Python, R, SQL, Machine Learning, 4+ years experience",
                     "Analyze data, build ML models, create reports and visualizations",
                     JobType.FULL_TIME, ExperienceLevel.SENIOR, 
                     new BigDecimal("200000"), new BigDecimal("300000"),
                     "Colombo", "Data Science", techCorp, techCorpHr, JobStatus.ACTIVE),
            
            createJob("Marketing Manager", 
                     "Lead our marketing efforts and drive brand awareness.",
                     "Digital marketing, social media, content creation, 5+ years experience",
                     "Develop marketing strategies, manage campaigns, analyze performance",
                     JobType.FULL_TIME, ExperienceLevel.MANAGER, 
                     new BigDecimal("150000"), new BigDecimal("220000"),
                     "Colombo", "Marketing", innovate, innovateHr, JobStatus.ACTIVE),
            
            createJob("Product Manager", 
                     "Drive product strategy and roadmap for our software products.",
                     "Product management, agile methodologies, 4+ years experience",
                     "Define product requirements, work with development teams, analyze market trends",
                     JobType.FULL_TIME, ExperienceLevel.MANAGER, 
                     new BigDecimal("180000"), new BigDecimal("250000"),
                     "Kandy", "Product Management", digital, digitalHr, JobStatus.ACTIVE),
            
            createJob("Junior Developer", 
                     "Great opportunity for recent graduates to start their career.",
                     "Java, JavaScript, basic programming concepts",
                     "Learn and grow with our development team, work on real projects",
                     JobType.FULL_TIME, ExperienceLevel.ENTRY_LEVEL, 
                     new BigDecimal("80000"), new BigDecimal("120000"),
                     "Colombo", "Technology", techCorp, techCorpHr, JobStatus.ACTIVE)
        );
    }

    private Job createJob(String title, String description, String requirements, String responsibilities,
                         JobType jobType, ExperienceLevel experienceLevel, BigDecimal salaryMin, BigDecimal salaryMax,
                         String location, String industry, Company company, User postedBy, JobStatus status) {
        Job job = new Job();
        job.setTitle(title);
        job.setDescription(description);
        job.setRequirements(requirements);
        job.setResponsibilities(responsibilities);
        job.setJobType(jobType);
        job.setExperienceLevel(experienceLevel);
        job.setSalaryMin(salaryMin);
        job.setSalaryMax(salaryMax);
        job.setLocation(location);
        job.setIndustry(industry);
        job.setCompany(company);
        job.setPostedBy(postedBy);
        job.setStatus(status);
        job.setPostedDate(LocalDateTime.now());
        job.setActive(true);
        return job;
    }

    private List<JobApplication> createSampleApplications(List<Job> jobs, List<User> users) {
        User john = users.stream().filter(u -> u.getEmail().equals("john.doe@email.com")).findFirst().orElse(users.get(6));
        User jane = users.stream().filter(u -> u.getEmail().equals("jane.smith@email.com")).findFirst().orElse(users.get(7));
        User mike = users.stream().filter(u -> u.getEmail().equals("mike.wilson@email.com")).findFirst().orElse(users.get(8));
        User sarah = users.stream().filter(u -> u.getEmail().equals("sarah.jones@email.com")).findFirst().orElse(users.get(9));

        return Arrays.asList(
            createApplication(jobs.get(0), john, 
                            "I am excited to apply for the Senior Software Engineer position. With 6 years of experience in Java and Spring Boot, I believe I can contribute significantly to your team.",
                            "Available for immediate start, willing to relocate to Colombo"),
            
            createApplication(jobs.get(1), jane, 
                            "As a passionate frontend developer with 4 years of experience in React and TypeScript, I am eager to join your team and create amazing user experiences.",
                            "Portfolio available at jane-smith.dev"),
            
            createApplication(jobs.get(2), mike, 
                            "I have extensive experience in AWS and DevOps practices. I am particularly interested in your cloud infrastructure and automation initiatives.",
                            "Certified AWS Solutions Architect"),
            
            createApplication(jobs.get(3), sarah, 
                            "With a strong background in UI/UX design and user research, I am excited about the opportunity to create beautiful interfaces for your products.",
                            "Design portfolio and case studies available"),
            
            createApplication(jobs.get(4), john, 
                            "I have a Master's degree in Data Science and 5 years of experience in Python and machine learning. I am excited about the opportunity to work with your data team.",
                            "Published research papers available"),
            
            createApplication(jobs.get(0), mike, 
                            "I am a senior developer with 7 years of experience in Java and Spring Boot. I am looking for new challenges and believe this role would be a great fit.",
                            "Open to discussing salary expectations"),
            
            createApplication(jobs.get(1), sarah, 
                            "I am a frontend developer with 3 years of experience. I am passionate about creating user-friendly interfaces and would love to join your team.",
                            "Currently working on React projects")
        );
    }

    private JobApplication createApplication(Job job, User applicant, String coverLetter, String additionalNotes) {
        JobApplication application = new JobApplication();
        application.setJob(job);
        application.setApplicant(applicant);
        application.setCoverLetter(coverLetter);
        application.setAdditionalNotes(additionalNotes);
        application.setStatus(ApplicationStatus.PENDING);
        application.setAppliedDate(LocalDateTime.now());
        application.setActive(true);
        return application;
    }
}
