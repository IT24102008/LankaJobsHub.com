package com.lankajobshub.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "interviews")
public class Interview {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "application_id", nullable = false)
    private JobApplication jobApplication;

    @Column(name = "scheduled_date", nullable = false)
    private LocalDateTime interviewDate;

    // Legacy column present in existing DB schema that is non-nullable
    @Column(name = "interview_date", nullable = false)
    private LocalDateTime interviewDateLegacy;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "interviewer_id", nullable = false)
    private User interviewer;

    // Legacy denormalized interviewer column present in existing DB schema
    @Column(name = "interviewer", nullable = false)
    private String interviewerLegacy;

    @Column(name = "location")
    private String location;

    @Column(name = "notes", columnDefinition = "TEXT")
    private String notes;

    @Column(name = "duration_minutes") 
    private int durationMinutes = 60;

    @Enumerated(EnumType.STRING)
    @Column(name = "interview_type", nullable = false)
    private InterviewType interviewType;

    @Column(name = "feedback", columnDefinition = "TEXT")
    private String feedback;

    @Column(name = "created_date", nullable = false)
    private LocalDateTime createdDate;

    @Column(name = "updated_date")
    private LocalDateTime updatedDate;

    @Enumerated(EnumType.STRING)
    @Column(name = "status", nullable = false)
    private InterviewStatus status;

    // Constructors
    public Interview() {
    }

    public Interview(JobApplication jobApplication, LocalDateTime interviewDate, User interviewer, int durationMinutes, InterviewType interviewType, String location, String notes, InterviewStatus status, String feedback) {
        this.jobApplication = jobApplication;
        this.interviewDate = interviewDate;
        this.interviewer = interviewer;
        this.durationMinutes = durationMinutes;
        this.interviewType = interviewType;
        this.location = location;
        this.notes = notes;
        this.status = status;
        this.feedback = feedback;
    }

    // Getters and Setters
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public JobApplication getJobApplication() {
        return jobApplication;
    }

    public void setJobApplication(JobApplication jobApplication) {
        this.jobApplication = jobApplication;
    }

    public LocalDateTime getInterviewDate() {
        return interviewDate;
    }

    public void setInterviewDate(LocalDateTime interviewDate) {
        this.interviewDate = interviewDate;
    }

    public LocalDateTime getInterviewDateLegacy() {
        return interviewDateLegacy;
    }

    public void setInterviewDateLegacy(LocalDateTime interviewDateLegacy) {
        this.interviewDateLegacy = interviewDateLegacy;
    }

    public User getInterviewer() {
        return interviewer;
    }

    public void setInterviewer(User interviewer) {
        this.interviewer = interviewer;
    }

    public String getInterviewerLegacy() {
        return interviewerLegacy;
    }

    public void setInterviewerLegacy(String interviewerLegacy) {
        this.interviewerLegacy = interviewerLegacy;
    }

    public int getDurationMinutes() {
        return durationMinutes;
    }

    public void setDurationMinutes(int durationMinutes) {
        this.durationMinutes = durationMinutes;
    }

    public InterviewType getInterviewType() {
        return interviewType;
    }

    public void setInterviewType(InterviewType interviewType) {
        this.interviewType = interviewType;
    }

    public String getFeedback() {
        return feedback;
    }

    public void setFeedback(String feedback) {
        this.feedback = feedback;
    }

    public LocalDateTime getCreatedDate() {
        return createdDate;
    }

    public void setCreatedDate(LocalDateTime createdDate) {
        this.createdDate = createdDate;
    }

    public LocalDateTime getUpdatedDate() {
        return updatedDate;
    }

    public void setUpdatedDate(LocalDateTime updatedDate) {
        this.updatedDate = updatedDate;
    }

    public String getLocation() {
        return location;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public String getNotes() {
        return notes;
    }

    public void setNotes(String notes) {
        this.notes = notes;
    }

    public InterviewStatus getStatus() {
        return status;
    }

    public void setStatus(InterviewStatus status) {
        this.status = status;
    }

    @PrePersist
    protected void onCreate() {
        createdDate = LocalDateTime.now();
    }

    @PreUpdate
    protected void onUpdate() {
        updatedDate = LocalDateTime.now();
    }

    @Override
    // Update toString
    public String toString() {
        return "Interview{" +
               "id=" + id +
               ", jobApplicationId=" + (jobApplication != null ? jobApplication.getId() : "null") +
               ", interviewDate=" + interviewDate +
               ", interviewerId=" + (interviewer != null ? interviewer.getId() : "null") +
               ", durationMinutes=" + durationMinutes +
               ", interviewType=" + interviewType +
               ", location='" + location + '\'' +
               ", notes='" + notes + '\'' +
               ", status=" + status +
               ", feedback='" + feedback + '\'' +
               ", createdDate=" + createdDate +
               ", updatedDate=" + updatedDate +
               '}';
    }
}