package com.lankajobshub.service;

import com.lankajobshub.model.Job;
import com.lankajobshub.model.JobStatus;
import com.lankajobshub.model.JobType;
import com.lankajobshub.model.ExperienceLevel;
import com.lankajobshub.model.User;
import com.lankajobshub.model.UserStatus;
import org.springframework.stereotype.Service;
import org.springframework.beans.factory.annotation.Autowired;

import java.time.LocalDateTime;
import java.util.*;
import java.util.concurrent.atomic.AtomicLong;
import java.util.stream.Collectors;

@Service
public class JobService {

    @Autowired
    private UserService userService;

    @Autowired
    private EmailService emailService;

    // In-memory storage
    private final Map<Long, Job> jobs = new HashMap<>();
    private final AtomicLong idCounter = new AtomicLong(1);

    public Job createJob(Job job, Long postedByUserId) {
        User user = userService.findById(postedByUserId)
            .orElseThrow(() -> new RuntimeException("User not found with id: " + postedByUserId));
            
        if (user.getStatus() != UserStatus.ACTIVE) {
            throw new RuntimeException("User account is not active");
        }
        
        job.setId(idCounter.getAndIncrement());
        job.setPostedBy(user);
        job.setStatus(JobStatus.PENDING); // Default to pending for admin approval
        job.setPostedDate(LocalDateTime.now());
        job.setActive(false); // Inactive until approved
        
        jobs.put(job.getId(), job);
        
        // Send email notification
        try {
            emailService.sendJobPostedNotification(job);
        } catch (Exception e) {
            // Log error but don't fail job creation
            System.err.println("Error sending job posted notification: " + e.getMessage());
        }
        
        return job;
    }

    public Optional<Job> findById(Long id) {
        return Optional.ofNullable(jobs.get(id));
    }

    public List<Job> findAllActiveJobs() {
        return jobs.values().stream()
                .filter(Job::isActive)
                .collect(Collectors.toList());
    }

    public List<Job> findByCompany(Long companyId) {
        return jobs.values().stream()
                .filter(job -> job.getCompany() != null && job.getCompany().getId().equals(companyId))
                .collect(Collectors.toList());
    }

    public List<Job> findByPostedBy(Long userId) {
        return jobs.values().stream()
                .filter(job -> job.getPostedBy() != null && job.getPostedBy().getId().equals(userId))
                .collect(Collectors.toList());
    }

    public List<Job> findByJobType(JobType jobType) {
        return jobs.values().stream()
                .filter(job -> job.getJobType() == jobType)
                .collect(Collectors.toList());
    }

    public List<Job> findByStatus(JobStatus status) {
        return jobs.values().stream()
                .filter(job -> job.getStatus() == status)
                .collect(Collectors.toList());
    }

    public List<Job> findByExperienceLevel(ExperienceLevel level) {
        return jobs.values().stream()
                .filter(job -> job.getExperienceLevel() == level)
                .collect(Collectors.toList());
    }

    public List<Job> findByLocation(String location) {
        return jobs.values().stream()
                .filter(job -> location == null || job.getLocation().toLowerCase().contains(location.toLowerCase()))
                .collect(Collectors.toList());
    }

    public List<Job> findByIndustry(String industry) {
        return jobs.values().stream()
                .filter(job -> industry == null || job.getIndustry().toLowerCase().contains(industry.toLowerCase()))
                .collect(Collectors.toList());
    }

    public List<Job> searchJobs(String keyword) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return new ArrayList<>(jobs.values());
        }
        String searchTerm = keyword.toLowerCase();
        return jobs.values().stream()
                .filter(job -> job.getTitle().toLowerCase().contains(searchTerm) ||
                              job.getDescription().toLowerCase().contains(searchTerm) ||
                              job.getRequirements().toLowerCase().contains(searchTerm))
                .collect(Collectors.toList());
    }

    public List<Job> findJobs(String keyword, String location, JobType jobType, ExperienceLevel experienceLevel) {
        String searchTerm = keyword != null ? keyword.trim().toLowerCase() : null;
        String locTerm = location != null ? location.trim().toLowerCase() : null;

        return jobs.values().stream()
                .filter(Job::isActive)
                .filter(job -> searchTerm == null || searchTerm.isEmpty() ||
                        job.getTitle().toLowerCase().contains(searchTerm) ||
                        job.getDescription().toLowerCase().contains(searchTerm) ||
                        job.getRequirements().toLowerCase().contains(searchTerm))
                .filter(job -> locTerm == null || locTerm.isEmpty() ||
                        (job.getLocation() != null && job.getLocation().toLowerCase().contains(locTerm)))
                .filter(job -> jobType == null || job.getJobType() == jobType)
                .filter(job -> experienceLevel == null || job.getExperienceLevel() == experienceLevel)
                .collect(Collectors.toList());
    }

    public Job updateJob(Job job) {
        Job existing = jobs.get(job.getId());
        if (existing != null) {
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
            return existing;
        }
        throw new RuntimeException("Job not found with id: " + job.getId());
    }

    public boolean deleteJob(Long id) {
        return jobs.remove(id) != null;
    }

    public Job changeJobStatus(Long jobId, JobStatus status) {
        Job job = jobs.get(jobId);
        if (job != null) {
            job.setStatus(status);
            return job;
        }
        throw new RuntimeException("Job not found with id: " + jobId);
    }
}
