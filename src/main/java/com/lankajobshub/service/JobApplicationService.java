package com.lankajobshub.service;

import com.lankajobshub.model.JobApplication;
import com.lankajobshub.model.ApplicationStatus;
import com.lankajobshub.model.Job;
import com.lankajobshub.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.*;
import java.util.concurrent.atomic.AtomicLong;
import java.util.stream.Collectors;

@Service
public class JobApplicationService {

    @Autowired
    private JobService jobService;

    @Autowired
    private UserService userService;

    @Autowired
    private EmailService emailService;

    // In-memory storage
    private final Map<Long, JobApplication> applications = new HashMap<>();
    private final AtomicLong idCounter = new AtomicLong(1);

    public JobApplication createApplication(Long jobId, Long applicantId, String coverLetter, String additionalNotes) {
        Job job = jobService.findById(jobId)
            .orElseThrow(() -> new RuntimeException("Job not found with id: " + jobId));
        
        User applicant = userService.findById(applicantId)
            .orElseThrow(() -> new RuntimeException("User not found with id: " + applicantId));

        JobApplication application = new JobApplication();
        application.setId(idCounter.getAndIncrement());
        application.setJob(job);
        application.setApplicant(applicant);
        application.setCoverLetter(coverLetter);
        application.setAdditionalNotes(additionalNotes);
        application.setStatus(ApplicationStatus.PENDING);
        application.setAppliedDate(LocalDateTime.now());
        application.setActive(true);

        applications.put(application.getId(), application);
        
        // Send email notification
        try {
            emailService.sendJobApplicationNotification(application);
        } catch (Exception e) {
            // Log error but don't fail application creation
            System.err.println("Error sending application notification: " + e.getMessage());
        }
        
        return application;
    }

    public Optional<JobApplication> findById(Long id) {
        return Optional.ofNullable(applications.get(id));
    }

    public List<JobApplication> findByJobId(Long jobId) {
        return applications.values().stream()
                .filter(app -> app.getJob() != null && app.getJob().getId().equals(jobId))
                .collect(Collectors.toList());
    }

    public List<JobApplication> findByApplicantId(Long applicantId) {
        return applications.values().stream()
                .filter(app -> app.getApplicant() != null && app.getApplicant().getId().equals(applicantId))
                .collect(Collectors.toList());
    }

    public List<JobApplication> findByStatus(ApplicationStatus status) {
        return applications.values().stream()
                .filter(app -> app.getStatus() == status)
                .collect(Collectors.toList());
    }

    public List<JobApplication> findByJobIdAndStatus(Long jobId, ApplicationStatus status) {
        return applications.values().stream()
                .filter(app -> app.getJob() != null && app.getJob().getId().equals(jobId) && app.getStatus() == status)
                .collect(Collectors.toList());
    }

    public List<JobApplication> findByApplicantIdAndStatus(Long applicantId, ApplicationStatus status) {
        return applications.values().stream()
                .filter(app -> app.getApplicant() != null && app.getApplicant().getId().equals(applicantId) && app.getStatus() == status)
                .collect(Collectors.toList());
    }

    public long countApplicationsByJobId(Long jobId) {
        return applications.values().stream()
                .filter(app -> app.getJob() != null && app.getJob().getId().equals(jobId))
                .count();
    }

    public long countApplicationsByApplicantId(Long applicantId) {
        return applications.values().stream()
                .filter(app -> app.getApplicant() != null && app.getApplicant().getId().equals(applicantId))
                .count();
    }

    public JobApplication updateApplicationStatus(Long applicationId, ApplicationStatus status) {
        JobApplication application = applications.get(applicationId);
        if (application == null) {
            throw new RuntimeException("Application not found with id: " + applicationId);
        }
        
        application.setStatus(status);
        application.setReviewedDate(LocalDateTime.now());
        
        // Send email notification for status update
        try {
            emailService.sendApplicationStatusUpdate(application);
        } catch (Exception e) {
            // Log error but don't fail status update
            System.err.println("Error sending status update notification: " + e.getMessage());
        }
        
        return application;
    }

    public boolean deleteApplication(Long id) {
        return applications.remove(id) != null;
    }

    public List<JobApplication> findRecentApplications() {
        LocalDateTime since = LocalDateTime.now().minusDays(7);
        return applications.values().stream()
                .filter(app -> app.getAppliedDate() != null && app.getAppliedDate().isAfter(since))
                .collect(Collectors.toList());
    }

    public long countAllApplications() {
        return applications.size();
    }

    public List<JobApplication> findAll() {
        return new ArrayList<>(applications.values());
    }
}
