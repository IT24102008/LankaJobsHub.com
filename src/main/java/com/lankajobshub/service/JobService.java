package com.lankajobshub.service;

import com.lankajobshub.model.Job;
import com.lankajobshub.model.JobStatus;
import com.lankajobshub.model.JobType;
import com.lankajobshub.model.ExperienceLevel;
import com.lankajobshub.model.User;
import com.lankajobshub.model.UserStatus;
import com.lankajobshub.repository.JobRepository;
import org.springframework.stereotype.Service;
import org.springframework.beans.factory.annotation.Autowired;

import java.time.LocalDateTime;
import java.util.*;
import java.util.stream.Collectors;

@Service
public class JobService {

    @Autowired
    private UserService userService;

    @Autowired
    private EmailService emailService;

    @Autowired
    private JobRepository jobRepository;

    public Job createJob(Job job, Long postedByUserId) {
        User user = userService.findById(postedByUserId)
            .orElseThrow(() -> new RuntimeException("User not found with id: " + postedByUserId));

        if (user.getStatus() != UserStatus.ACTIVE) {
            throw new RuntimeException("User account is not active");
        }

        job.setPostedBy(user);
        job.setStatus(JobStatus.PENDING); // Default to pending for admin approval
        job.setPostedDate(LocalDateTime.now());
        job.setActive(false); // Inactive until approved

        Job saved = jobRepository.save(job);

        try {
            emailService.sendJobPostedNotification(saved);
        } catch (Exception e) {
            System.err.println("Error sending job posted notification: " + e.getMessage());
        }

        return saved;
    }

    public Optional<Job> findById(Long id) {
        return jobRepository.findById(id);
    }

    public List<Job> findAllActiveJobs() {
        return jobRepository.findByStatus(JobStatus.ACTIVE).stream()
                .filter(Job::isActive)
                .collect(Collectors.toList());
    }

    public List<Job> findByCompany(Long companyId) {
        return jobRepository.findByCompanyId(companyId);
    }

    public List<Job> findByPostedBy(Long userId) {
        return jobRepository.findByPostedById(userId);
    }

    public List<Job> findByJobType(JobType jobType) {
        return jobRepository.findByJobType(jobType);
    }

    public List<Job> findByStatus(JobStatus status) {
        return jobRepository.findByStatus(status);
    }

    public List<Job> findByExperienceLevel(ExperienceLevel level) {
        return jobRepository.findByExperienceLevel(level);
    }

    public List<Job> findByLocation(String location) {
        return jobRepository.findByLocation(location);
    }

    public List<Job> findByIndustry(String industry) {
        return jobRepository.findByIndustry(industry);
    }

    public List<Job> searchJobs(String keyword) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return jobRepository.findAll();
        }
        return jobRepository.searchJobs(keyword);
    }

    public List<Job> findJobs(String keyword, String location, JobType jobType, ExperienceLevel experienceLevel) {
        List<Job> base = (keyword == null || keyword.trim().isEmpty())
                ? jobRepository.findAll()
                : jobRepository.searchJobs(keyword);

        return base.stream()
                .filter(job -> location == null || location.trim().isEmpty() ||
                        (job.getLocation() != null && job.getLocation().toLowerCase().contains(location.trim().toLowerCase())))
                .filter(job -> jobType == null || job.getJobType() == jobType)
                .filter(job -> experienceLevel == null || job.getExperienceLevel() == experienceLevel)
                .collect(Collectors.toList());
    }

    public Job updateJob(Job job) {
        Job existing = jobRepository.findById(job.getId())
                .orElseThrow(() -> new RuntimeException("Job not found with id: " + job.getId()));

        existing.setTitle(job.getTitle());
        existing.setDescription(job.getDescription());
        existing.setRequirements(job.getRequirements());
        existing.setResponsibilities(job.getResponsibilities());
        existing.setJobType(job.getJobType());
        existing.setExperienceLevel(job.getExperienceLevel());
        existing.setSalaryMin(job.getSalaryMin());
        existing.setSalaryMax(job.getSalaryMax());
        existing.setLocation(job.getLocation());
        existing.setIndustry(job.getIndustry());
        existing.setDeadline(job.getDeadline());

        return jobRepository.save(existing);
    }

    public boolean deleteJob(Long id) {
        if (jobRepository.existsById(id)) {
            jobRepository.deleteById(id);
            return true;
        }
        return false;
    }

    public Job changeJobStatus(Long jobId, JobStatus status) {
        Job job = jobRepository.findById(jobId)
                .orElseThrow(() -> new RuntimeException("Job not found with id: " + jobId));
        job.setStatus(status);
        return jobRepository.save(job);
    }
}
