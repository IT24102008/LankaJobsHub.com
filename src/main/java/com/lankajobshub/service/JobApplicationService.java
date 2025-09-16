package com.lankajobshub.service;

import com.lankajobshub.model.JobApplication;
import com.lankajobshub.model.ApplicationStatus;
import com.lankajobshub.model.Job;
import com.lankajobshub.model.User;
import com.lankajobshub.repository.JobApplicationRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.*;

@Service
public class JobApplicationService {

    @Autowired
    private JobService jobService;

    @Autowired
    private UserService userService;

    @Autowired
    private EmailService emailService;

    @Autowired
    private JobApplicationRepository jobApplicationRepository;

    public JobApplication createApplication(Long jobId, Long applicantId, String coverLetter, String additionalNotes) {
        Job job = jobService.findById(jobId)
            .orElseThrow(() -> new RuntimeException("Job not found with id: " + jobId));

        User applicant = userService.findById(applicantId)
            .orElseThrow(() -> new RuntimeException("User not found with id: " + applicantId));

        JobApplication application = new JobApplication();
        application.setJob(job);
        application.setApplicant(applicant);
        application.setCoverLetter(coverLetter);
        application.setAdditionalNotes(additionalNotes);
        application.setStatus(ApplicationStatus.PENDING);
        application.setAppliedDate(LocalDateTime.now());
        application.setActive(true);

        JobApplication saved = jobApplicationRepository.save(application);

        try {
            emailService.sendJobApplicationNotification(saved);
        } catch (Exception e) {
            System.err.println("Error sending application notification: " + e.getMessage());
        }

        return saved;
    }

    public Optional<JobApplication> findById(Long id) {
        return jobApplicationRepository.findById(id);
    }

    public List<JobApplication> findByJobId(Long jobId) {
        return jobApplicationRepository.findByJobId(jobId);
    }

    public List<JobApplication> findByApplicantId(Long applicantId) {
        return jobApplicationRepository.findByApplicantId(applicantId);
    }

    public List<JobApplication> findByStatus(ApplicationStatus status) {
        return jobApplicationRepository.findByStatus(status);
    }

    public List<JobApplication> findByJobIdAndStatus(Long jobId, ApplicationStatus status) {
        return jobApplicationRepository.findByJobIdAndStatus(jobId, status);
    }

    public List<JobApplication> findByApplicantIdAndStatus(Long applicantId, ApplicationStatus status) {
        return jobApplicationRepository.findByApplicantIdAndStatus(applicantId, status);
    }

    public long countApplicationsByJobId(Long jobId) {
        return jobApplicationRepository.countByJobId(jobId);
    }

    public long countApplicationsByApplicantId(Long applicantId) {
        return jobApplicationRepository.countByApplicantId(applicantId);
    }

    public JobApplication updateApplicationStatus(Long applicationId, ApplicationStatus status) {
        JobApplication application = jobApplicationRepository.findById(applicationId)
                .orElseThrow(() -> new RuntimeException("Application not found with id: " + applicationId));
        application.setStatus(status);
        application.setReviewedDate(LocalDateTime.now());

        JobApplication saved = jobApplicationRepository.save(application);

        try {
            emailService.sendApplicationStatusUpdate(saved);
        } catch (Exception e) {
            System.err.println("Error sending status update notification: " + e.getMessage());
        }

        return saved;
    }

    public boolean deleteApplication(Long id) {
        if (jobApplicationRepository.existsById(id)) {
            jobApplicationRepository.deleteById(id);
            return true;
        }
        return false;
    }

    public List<JobApplication> findRecentApplications() {
        // Example: last 7 days via repository custom query could be added; fallback to fetching all and filtering
        LocalDateTime since = LocalDateTime.now().minusDays(7);
        return jobApplicationRepository.findApplicationsSince(since);
    }

    public long countAllApplications() {
        return jobApplicationRepository.count();
    }

    public List<JobApplication> findAll() {
        return jobApplicationRepository.findAll();
    }
}
