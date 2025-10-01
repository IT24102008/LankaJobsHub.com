package com.lankajobshub.controller;

import com.lankajobshub.model.Interview;
import com.lankajobshub.model.InterviewStatus;
import com.lankajobshub.model.InterviewType;
import com.lankajobshub.model.User;
import com.lankajobshub.model.UserRole;
import com.lankajobshub.model.JobApplication;
import com.lankajobshub.service.InterviewService;
import com.lankajobshub.service.JobApplicationService;
import com.lankajobshub.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpSession;
import java.time.LocalDateTime;
import java.time.format.DateTimeParseException;
import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping("/interviews")
public class InterviewController {

    @Autowired
    private InterviewService interviewService;

    @Autowired
    private JobApplicationService jobApplicationService;

    @Autowired
    private UserService userService;

    @GetMapping("/application/{applicationId}")
    public String listInterviewsForApplication(@PathVariable Long applicationId, Model model, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/users/login";
        }
        UserRole role = user.getRole();
        Optional<JobApplication> optApp = jobApplicationService.findById(applicationId);
        if (!optApp.isPresent()) {
            return "redirect:/dashboard";
        }
        JobApplication app = optApp.get();
        boolean isAuthorized = role == UserRole.HR_ASSISTANT || role == UserRole.RECRUITMENT_MANAGER ||
          (role == UserRole.JOB_SEEKER && app.getApplicant().getId().equals(user.getId()));
        if (!isAuthorized) {
            return "redirect:/dashboard";
        }
        List<Interview> interviews = interviewService.findByJobApplicationId(applicationId);
        model.addAttribute("interviews", interviews);
        model.addAttribute("applicationId", applicationId);
        return "interview/list";
    }

    @GetMapping("/schedule/{applicationId}")
    public String showScheduleInterviewForm(@PathVariable Long applicationId, Model model, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/users/login";
        }
        UserRole role = user.getRole();
        if (role != UserRole.HR_ASSISTANT && role != UserRole.RECRUITMENT_MANAGER) {
            return "redirect:/dashboard";
        }
        jobApplicationService.findById(applicationId).ifPresent(jobApplication -> {
            model.addAttribute("jobApplication", jobApplication);
            model.addAttribute("interview", new Interview());
            model.addAttribute("interviewers", userService.findByRoles(List.of(UserRole.HR_ASSISTANT, UserRole.RECRUITMENT_MANAGER)));
        });
        return "interview/schedule";
    }

    @PostMapping("/schedule/{applicationId}")
    public String scheduleInterview(@PathVariable Long applicationId,
                                    @RequestParam Long interviewerId,
                                    @RequestParam("interviewDateTime") String interviewDateTime,
                                    @RequestParam String location,
                                    @RequestParam String notes,
                                    @RequestParam(name = "interviewType", required = false) InterviewType interviewType,
                                    HttpSession session,
                                    RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/users/login";
        }
        UserRole role = user.getRole();
        if (role != UserRole.HR_ASSISTANT && role != UserRole.RECRUITMENT_MANAGER) {
            return "redirect:/dashboard";
        }
        try {
            LocalDateTime parsedDateTime = LocalDateTime.parse(interviewDateTime);
            User interviewer = userService.findById(interviewerId).orElseThrow(() -> new RuntimeException("Interviewer not found"));
            interviewService.scheduleInterview(applicationId, parsedDateTime, interviewer, location, notes, interviewType);
            redirectAttributes.addFlashAttribute("success", "Interview scheduled successfully!");
            return "redirect:/interviews/application/" + applicationId;
        } catch (DateTimeParseException e) {
            redirectAttributes.addFlashAttribute("error", "Invalid date/time format. Please use YYYY-MM-DDTHH:MM.");
            return "redirect:/interviews/schedule/" + applicationId;
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", "Failed to schedule interview: " + e.getMessage());
            return "redirect:/interviews/schedule/" + applicationId;
        }
    }

    @GetMapping("/edit/{interviewId}")
    public String showEditInterviewForm(@PathVariable Long interviewId, Model model, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/users/login";
        }
        UserRole role = user.getRole();
        if (role != UserRole.HR_ASSISTANT && role != UserRole.RECRUITMENT_MANAGER) {
            return "redirect:/dashboard";
        }
        interviewService.findById(interviewId).ifPresent(interview -> {
            model.addAttribute("interview", interview);
            model.addAttribute("interviewStatuses", InterviewStatus.values());
            model.addAttribute("interviewers", userService.findByRoles(List.of(UserRole.HR_ASSISTANT, UserRole.RECRUITMENT_MANAGER)));
            model.addAttribute("currentInterviewerId", interview.getInterviewer() != null ? interview.getInterviewer().getId() : null);
        });
        return "interview/edit";
    }

    @PostMapping("/edit/{interviewId}")
    public String updateInterview(@PathVariable Long interviewId,
                                  @RequestParam Long interviewerId,
                                  @RequestParam("interviewDateTime") String interviewDateTime,
                                  @RequestParam String location,
                                  @RequestParam String notes,
                                  @RequestParam InterviewStatus status,
                                  HttpSession session,
                                  RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/users/login";
        }
        UserRole role = user.getRole();
        if (role != UserRole.HR_ASSISTANT && role != UserRole.RECRUITMENT_MANAGER) {
            return "redirect:/dashboard";
        }
        try {
            LocalDateTime parsedDateTime = LocalDateTime.parse(interviewDateTime);
            User interviewer = userService.findById(interviewerId).orElseThrow(() -> new RuntimeException("Interviewer not found"));
            Interview updatedInterview = interviewService.updateInterview(
                interviewId, parsedDateTime, interviewer, location, notes, status
            );
            redirectAttributes.addFlashAttribute("success", "Interview updated successfully!");
            return "redirect:/interviews/application/" + updatedInterview.getJobApplication().getId();
        } catch (DateTimeParseException e) {
            redirectAttributes.addFlashAttribute("error", "Invalid date/time format. Please use YYYY-MM-DDTHH:MM.");
            return "redirect:/interviews/edit/" + interviewId;
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", "Failed to update interview: " + e.getMessage());
            return "redirect:/interviews/edit/" + interviewId;
        }
    }

    @PostMapping("/cancel/{interviewId}")
    public String cancelInterview(@PathVariable Long interviewId, HttpSession session, RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/users/login";
        }
        UserRole role = user.getRole();
        Interview interview = interviewService.findById(interviewId).orElseThrow(() -> new RuntimeException("Interview not found"));
        boolean isAuthorized = role == UserRole.HR_ASSISTANT || role == UserRole.RECRUITMENT_MANAGER ||
          (role == UserRole.JOB_SEEKER && interview.getJobApplication().getApplicant().getId().equals(user.getId()));
        if (!isAuthorized) {
            return "redirect:/dashboard";
        }
        try {
            interviewService.cancelInterview(interviewId);
            redirectAttributes.addFlashAttribute("success", "Interview canceled successfully.");
            return "redirect:/interviews/application/" + interview.getJobApplication().getId();
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", "Failed to cancel interview: " + e.getMessage());
            return "redirect:/interviews/edit/" + interviewId;
        }
    }

    @PostMapping("/delete/{interviewId}")
    public String deleteInterview(@PathVariable Long interviewId, HttpSession session, RedirectAttributes redirectAttributes) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/users/login";
        }
        UserRole role = user.getRole();
        if (role != UserRole.HR_ASSISTANT && role != UserRole.RECRUITMENT_MANAGER) {
            return "redirect:/dashboard";
        }
        try {
            Interview interview = interviewService.findById(interviewId).orElseThrow(() -> new RuntimeException("Interview not found"));
            Long applicationId = interview.getJobApplication().getId();
            interviewService.deleteInterview(interviewId);
            redirectAttributes.addFlashAttribute("success", "Interview deleted successfully.");
            return "redirect:/interviews/application/" + applicationId;
        } catch (RuntimeException e) {
            redirectAttributes.addFlashAttribute("error", "Failed to delete interview: " + e.getMessage());
            return "redirect:/interviews/list";
        }
    }

    @GetMapping("/my")
    public String listMyInterviews(Model model, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/users/login";
        }
        if (user.getRole() != UserRole.JOB_SEEKER) {
            return "redirect:/dashboard";
        }
        List<Interview> interviews = interviewService.findInterviewsForApplicant(user.getId());
        model.addAttribute("interviews", interviews);
        return "interview/my-list";
    }

    @GetMapping("/all")
    public String listAllRelevantInterviews(Model model, HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/users/login";
        }
        UserRole role = user.getRole();
        if (role != UserRole.HR_ASSISTANT && role != UserRole.RECRUITMENT_MANAGER) {
            return "redirect:/dashboard";
        }

        // Show all interviews for HR/Admin; else show related to their jobs
        List<Interview> interviews;
        switch (role) {
            case HR_ASSISTANT:
            case RECRUITMENT_MANAGER:
                interviews = interviewService.findAll();
                break;
            case ADMIN:
                interviews = interviewService.findAll();
                break;
            default:
                interviews = interviewService.findByJobPostedBy(user.getId());
        }
        model.addAttribute("interviews", interviews);
        model.addAttribute("currentUser", user);
        return "interview/all";
    }
}