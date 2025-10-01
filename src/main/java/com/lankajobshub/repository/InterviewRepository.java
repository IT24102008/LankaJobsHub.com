package com.lankajobshub.repository;

import com.lankajobshub.model.Interview;
import com.lankajobshub.model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface InterviewRepository extends JpaRepository<Interview, Long> {
    List<Interview> findByJobApplicationId(Long jobApplicationId);
    List<Interview> findByInterviewer(User interviewer);
    List<Interview> findByJobApplication_Job_PostedById(Long postedById);
}