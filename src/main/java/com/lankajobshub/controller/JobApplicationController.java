package com.lankajobshub.controller;

import com.lankajobshub.model.JobApplication;
import com.lankajobshub.model.ApplicationStatus;
import com.lankajobshub.model.User;
import com.lankajobshub.service.JobApplicationService;
import com.lankajobshub.service.JobService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/applications")
public class JobApplicationController {

    @Autowired
    private JobApplicationService applicationService;

    @Autowired
    private JobService jobService;

    @GetMapping("/apply/{jobId}")
    public String showApplicationForm(@PathVariable Long jobId, 
                                    HttpSession session, 
                                    Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/users/login";
        }

        jobService.findById(jobId).ifPresent(job -> {
            model.addAttribute("job", job);
        });
        
        model.addAttribute("application", new JobApplication());
        return "application/apply";
    }

    @PostMapping("/apply/{jobId}")
    public String submitApplication(@PathVariable Long jobId,
                                  @ModelAttribute JobApplication application,
                                  HttpSession session,
                                  RedirectAttributes redirectAttributes) {
        try {
            User user = (User) session.getAttribute("user");
            if (user == null) {
                return "redirect:/users/login";
            }

            JobApplication submittedApplication = applicationService.createApplication(
                jobId, user.getId(), application.getCoverLetter(), application.getAdditionalNotes()
            );
            
            redirectAttributes.addFlashAttribute("success", "Application submitted successfully!");
            return "redirect:/applications/my-applications";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Failed to submit application: " + e.getMessage());
            return "redirect:/applications/apply/" + jobId;
        }
    }

    @GetMapping("/my-applications")
    public String showMyApplications(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/users/login";
        }

        List<JobApplication> applications = applicationService.findByApplicantId(user.getId());
        model.addAttribute("applications", applications);
        return "application/my-applications";
    }

    @GetMapping("/job/{jobId}")
    public String showJobApplications(@PathVariable Long jobId,
                                    HttpSession session,
                                    Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/users/login";
        }

        // Check if user is Admin, HR roles, or the job owner
        jobService.findById(jobId).ifPresent(job -> {
            boolean isAdmin = user.getRole().name().equals("ADMIN");
            boolean isHR = user.getRole().name().equals("RECRUITMENT_MANAGER") || user.getRole().name().equals("HR_ASSISTANT");
            boolean isJobOwner = job.getPostedBy() != null && job.getPostedBy().getId().equals(user.getId());
            if (isAdmin || isHR || isJobOwner) {
                List<JobApplication> applications = applicationService.findByJobId(jobId);
                model.addAttribute("job", job);
                model.addAttribute("applications", applications);
            } else {
                model.addAttribute("error", "You are not authorized to view applications for this job.");
            }
        });
        
        return "application/job-applications";
    }

    @GetMapping("/all")
    public String listAllApplications(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null) {
            return "redirect:/users/login";
        }
        boolean isAdmin = user.getRole().name().equals("ADMIN");
        boolean isHR = user.getRole().name().equals("RECRUITMENT_MANAGER") || user.getRole().name().equals("HR_ASSISTANT");
        if (!(isAdmin || isHR)) {
            return "redirect:/dashboard";
        }
        List<JobApplication> applications = applicationService.findAll();
        model.addAttribute("applications", applications);
        return "application/all-applications";
    }

    @PostMapping("/{applicationId}/status")
    public String updateApplicationStatus(@PathVariable Long applicationId,
                                        @RequestParam ApplicationStatus status,
                                        HttpSession session,
                                        RedirectAttributes redirectAttributes) {
        try {
            User user = (User) session.getAttribute("user");
            if (user == null) {
                return "redirect:/users/login";
            }
            JobApplication application = applicationService.findById(applicationId)
                .orElseThrow(() -> new RuntimeException("Application not found"));

            boolean isAdmin = user.getRole().name().equals("ADMIN");
            boolean isHR = user.getRole().name().equals("RECRUITMENT_MANAGER") || user.getRole().name().equals("HR_ASSISTANT");
            boolean isJobOwner = application.getJob().getPostedBy() != null && application.getJob().getPostedBy().getId().equals(user.getId());

            if (!(isAdmin || isHR || isJobOwner)) {
                redirectAttributes.addFlashAttribute("error", "You are not authorized to update this application's status.");
                return "redirect:/applications/job/" + application.getJob().getId();
            }

            applicationService.updateApplicationStatus(applicationId, status);
            redirectAttributes.addFlashAttribute("success", "Application status updated successfully");
            return "redirect:/applications/job/" + application.getJob().getId();
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Failed to update application status: " + e.getMessage());
            return "redirect:/dashboard";
        }
    }

    @PostMapping("/{applicationId}/withdraw")
    public String withdrawApplication(@PathVariable Long applicationId,
                                    HttpSession session,
                                    RedirectAttributes redirectAttributes) {
        try {
            User user = (User) session.getAttribute("user");
            if (user == null) {
                return "redirect:/users/login";
            }

            applicationService.updateApplicationStatus(applicationId, ApplicationStatus.WITHDRAWN);
            redirectAttributes.addFlashAttribute("success", "Application withdrawn successfully");
            return "redirect:/applications/my-applications";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Failed to withdraw application: " + e.getMessage());
            return "redirect:/applications/my-applications";
        }
    }
}
