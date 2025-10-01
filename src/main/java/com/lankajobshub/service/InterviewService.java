package com.lankajobshub.service;

import com.lankajobshub.model.Interview;
import com.lankajobshub.model.InterviewStatus;
import com.lankajobshub.model.InterviewType;
import com.lankajobshub.model.JobApplication;
import com.lankajobshub.model.ApplicationStatus;
import com.lankajobshub.model.User;
import com.lankajobshub.repository.InterviewRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

@Service
public class InterviewService {

    @Autowired
    private InterviewRepository interviewRepository;

    @Autowired
    private JobApplicationService jobApplicationService;

    public List<Interview> findByJobApplicationId(Long jobApplicationId) {
        return interviewRepository.findByJobApplicationId(jobApplicationId);
    }

    public List<Interview> findByInterviewer(User interviewer) {
        return interviewRepository.findByInterviewer(interviewer);
    }

    public List<Interview> findByJobPostedBy(Long postedById) {
        return interviewRepository.findByJobApplication_Job_PostedById(postedById);
    }

    public Optional<Interview> findById(Long id) {
        return interviewRepository.findById(id);
    }

    public List<Interview> findAll() {
        return interviewRepository.findAll();
    }

    public Interview scheduleInterview(Long jobApplicationId, LocalDateTime interviewDateTime, User interviewer, String location, String notes, InterviewType interviewType) {
        Optional<JobApplication> optionalJobApplication = jobApplicationService.findById(jobApplicationId);
        if (!optionalJobApplication.isPresent()) {
            throw new RuntimeException("Job application not found");
        }

        JobApplication jobApplication = optionalJobApplication.get();
        Interview interview = new Interview();
        interview.setJobApplication(jobApplication);
        interview.setInterviewDate(interviewDateTime);
        interview.setInterviewDateLegacy(interviewDateTime);
        interview.setInterviewer(interviewer);
        // Populate legacy denormalized column with a readable name or email
        String interviewerLabel = interviewer.getFullName() != null && !interviewer.getFullName().isBlank()
            ? interviewer.getFullName() : interviewer.getEmail();
        interview.setInterviewerLegacy(interviewerLabel);
        interview.setLocation(location);
        interview.setNotes(notes);
        interview.setStatus(InterviewStatus.SCHEDULED);
        // Default interview type if not provided
        interview.setInterviewType(interviewType != null ? interviewType : InterviewType.IN_PERSON);

        Interview saved = interviewRepository.save(interview);

        // Update application status to INTERVIEW_SCHEDULED
        try {
            jobApplicationService.updateApplicationStatus(jobApplicationId, ApplicationStatus.INTERVIEW_SCHEDULED);
        } catch (Exception ignored) {
        }

        return saved;
    }

    public Interview updateInterview(Long interviewId, LocalDateTime interviewDateTime, User interviewer, String location, String notes, InterviewStatus status) {
        Optional<Interview> optionalInterview = interviewRepository.findById(interviewId);
        if (!optionalInterview.isPresent()) {
            throw new RuntimeException("Interview not found");
        }

        Interview interview = optionalInterview.get();
        interview.setInterviewDate(interviewDateTime);
        interview.setInterviewer(interviewer);
        interview.setLocation(location);
        interview.setNotes(notes);
        interview.setStatus(status);

        return interviewRepository.save(interview);
    }

    public void cancelInterview(Long interviewId) {
        Optional<Interview> optionalInterview = interviewRepository.findById(interviewId);
        if (!optionalInterview.isPresent()) {
            throw new RuntimeException("Interview not found");
        }

        Interview interview = optionalInterview.get();
        interview.setStatus(InterviewStatus.CANCELLED);
        interviewRepository.save(interview);
    }

    public void deleteInterview(Long interviewId) {
        interviewRepository.deleteById(interviewId);
    }

    public List<Interview> findInterviewsForApplicant(Long applicantId) {
        List<JobApplication> applications = jobApplicationService.findByApplicantId(applicantId);
        List<Interview> interviews = new ArrayList<>();
        for (JobApplication app : applications) {
            interviews.addAll(findByJobApplicationId(app.getId()));
        }
        return interviews;
    }
}