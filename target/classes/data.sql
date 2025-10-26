-- Sample Data for LankaJobsHub
-- This script can be run manually to populate the database with sample data

-- Sample Users
INSERT INTO users (email, password, role, status, created_date) VALUES
('admin@lankajobshub.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDa', 'ADMIN', 'ACTIVE', CURRENT_TIMESTAMP),
('cre@techcorp.lk', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDa', 'CLIENT_RELATIONS_EXECUTIVE', 'ACTIVE', CURRENT_TIMESTAMP),
('cre@innovate.lk', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDa', 'CLIENT_RELATIONS_EXECUTIVE', 'ACTIVE', CURRENT_TIMESTAMP),
('cre@digital.lk', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDa', 'CLIENT_RELATIONS_EXECUTIVE', 'ACTIVE', CURRENT_TIMESTAMP),
('hiring@techcorp.lk', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDa', 'COMPANY_HIRING_MANAGER', 'ACTIVE', CURRENT_TIMESTAMP),
('hiring@innovate.lk', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDa', 'COMPANY_HIRING_MANAGER', 'ACTIVE', CURRENT_TIMESTAMP),
('hiring@digital.lk', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDa', 'COMPANY_HIRING_MANAGER', 'ACTIVE', CURRENT_TIMESTAMP),
('recruitment@techcorp.lk', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDa', 'RECRUITMENT_MANAGER', 'ACTIVE', CURRENT_TIMESTAMP),
('recruitment@innovate.lk', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDa', 'RECRUITMENT_MANAGER', 'ACTIVE', CURRENT_TIMESTAMP),
('hr@techcorp.lk', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDa', 'HR_ASSISTANT', 'ACTIVE', CURRENT_TIMESTAMP),
('hr@innovate.lk', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDa', 'HR_ASSISTANT', 'ACTIVE', CURRENT_TIMESTAMP),
('hr@digital.lk', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDa', 'HR_ASSISTANT', 'ACTIVE', CURRENT_TIMESTAMP),
('john.doe@email.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDa', 'JOB_SEEKER', 'ACTIVE', CURRENT_TIMESTAMP),
('jane.smith@email.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDa', 'JOB_SEEKER', 'ACTIVE', CURRENT_TIMESTAMP),
('mike.wilson@email.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDa', 'JOB_SEEKER', 'ACTIVE', CURRENT_TIMESTAMP),
('sarah.jones@email.com', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDa', 'JOB_SEEKER', 'ACTIVE', CURRENT_TIMESTAMP);

-- Sample Companies
INSERT INTO companies (name, description, address, contact_person, phone_number, website_url, status, created_date) VALUES
('TechCorp Lanka', 'Leading technology solutions provider in Sri Lanka', 'Colombo', 'John Tech', '+94 11 234 5678', 'https://techcorp.lk', 'ACTIVE', CURRENT_TIMESTAMP),
('Innovate Lanka', 'Innovative software development company', 'Kandy', 'Mary Innovate', '+94 81 345 6789', 'https://innovate.lk', 'ACTIVE', CURRENT_TIMESTAMP),
('Digital Solutions', 'Digital transformation and consulting services', 'Galle', 'David Digital', '+94 91 456 7890', 'https://digitalsolutions.lk', 'ACTIVE', CURRENT_TIMESTAMP),
('Talent Hub', 'Professional recruitment and HR services', 'Colombo', 'Lisa Talent', '+94 11 567 8901', 'https://talenthub.lk', 'ACTIVE', CURRENT_TIMESTAMP),
('Career Connect', 'Career development and placement services', 'Jaffna', 'Raj Career', '+94 21 678 9012', 'https://careerconnect.lk', 'ACTIVE', CURRENT_TIMESTAMP);

-- Sample Jobs
INSERT INTO jobs (title, description, requirements, responsibilities, job_type, experience_level, salary_min, salary_max, location, industry, company_id, posted_by, status, posted_date, is_active) VALUES
('Senior Software Engineer', 'We are looking for an experienced software engineer to join our development team.', 'Java, Spring Boot, React, PostgreSQL, 5+ years experience', 'Develop and maintain web applications, code review, mentor junior developers', 'FULL_TIME', 'SENIOR', 150000, 250000, 'Colombo', 'Technology', 1, 2, 'ACTIVE', CURRENT_TIMESTAMP, 1),
('Frontend Developer', 'Join our frontend team to create amazing user experiences.', 'React, TypeScript, CSS, HTML, 3+ years experience', 'Build responsive web interfaces, optimize performance, collaborate with designers', 'FULL_TIME', 'MID_LEVEL', 120000, 180000, 'Colombo', 'Technology', 1, 2, 'ACTIVE', CURRENT_TIMESTAMP, 1),
('DevOps Engineer', 'Help us build and maintain our cloud infrastructure.', 'AWS, Docker, Kubernetes, CI/CD, 4+ years experience', 'Manage cloud infrastructure, automate deployments, monitor system performance', 'FULL_TIME', 'SENIOR', 180000, 280000, 'Kandy', 'Technology', 2, 3, 'ACTIVE', CURRENT_TIMESTAMP, 1),
('UI/UX Designer', 'Create beautiful and intuitive user interfaces for our products.', 'Figma, Adobe Creative Suite, user research, 3+ years experience', 'Design user interfaces, conduct user research, create design systems', 'FULL_TIME', 'MID_LEVEL', 100000, 150000, 'Galle', 'Design', 3, 4, 'ACTIVE', CURRENT_TIMESTAMP, 1),
('Data Scientist', 'Join our data team to extract insights from large datasets.', 'Python, R, SQL, Machine Learning, 4+ years experience', 'Analyze data, build ML models, create reports and visualizations', 'FULL_TIME', 'SENIOR', 200000, 300000, 'Colombo', 'Data Science', 1, 2, 'ACTIVE', CURRENT_TIMESTAMP, 1),
('Marketing Manager', 'Lead our marketing efforts and drive brand awareness.', 'Digital marketing, social media, content creation, 5+ years experience', 'Develop marketing strategies, manage campaigns, analyze performance', 'FULL_TIME', 'MANAGER', 150000, 220000, 'Colombo', 'Marketing', 2, 3, 'ACTIVE', CURRENT_TIMESTAMP, 1),
('Product Manager', 'Drive product strategy and roadmap for our software products.', 'Product management, agile methodologies, 4+ years experience', 'Define product requirements, work with development teams, analyze market trends', 'FULL_TIME', 'MANAGER', 180000, 250000, 'Kandy', 'Product Management', 3, 4, 'ACTIVE', CURRENT_TIMESTAMP, 1),
('Junior Developer', 'Great opportunity for recent graduates to start their career.', 'Java, JavaScript, basic programming concepts', 'Learn and grow with our development team, work on real projects', 'FULL_TIME', 'ENTRY_LEVEL', 80000, 120000, 'Colombo', 'Technology', 1, 2, 'ACTIVE', CURRENT_TIMESTAMP, 1);

-- Sample Job Applications
INSERT INTO job_applications (job_id, applicant_id, cover_letter, additional_notes, status, applied_date, is_active) VALUES
(1, 7, 'I am excited to apply for the Senior Software Engineer position. With 6 years of experience in Java and Spring Boot, I believe I can contribute significantly to your team.', 'Available for immediate start, willing to relocate to Colombo', 'PENDING', CURRENT_TIMESTAMP, 1),
(2, 8, 'As a passionate frontend developer with 4 years of experience in React and TypeScript, I am eager to join your team and create amazing user experiences.', 'Portfolio available at jane-smith.dev', 'PENDING', CURRENT_TIMESTAMP, 1),
(3, 9, 'I have extensive experience in AWS and DevOps practices. I am particularly interested in your cloud infrastructure and automation initiatives.', 'Certified AWS Solutions Architect', 'PENDING', CURRENT_TIMESTAMP, 1),
(4, 10, 'With a strong background in UI/UX design and user research, I am excited about the opportunity to create beautiful interfaces for your products.', 'Design portfolio and case studies available', 'PENDING', CURRENT_TIMESTAMP, 1),
(5, 7, 'I have a Master''s degree in Data Science and 5 years of experience in Python and machine learning. I am excited about the opportunity to work with your data team.', 'Published research papers available', 'PENDING', CURRENT_TIMESTAMP, 1),
(1, 9, 'I am a senior developer with 7 years of experience in Java and Spring Boot. I am looking for new challenges and believe this role would be a great fit.', 'Open to discussing salary expectations', 'PENDING', CURRENT_TIMESTAMP, 1),
(2, 10, 'I am a frontend developer with 3 years of experience. I am passionate about creating user-friendly interfaces and would love to join your team.', 'Currently working on React projects', 'PENDING', CURRENT_TIMESTAMP, 1);
