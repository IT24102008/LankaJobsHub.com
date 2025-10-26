# Test Plan for LankaJobsHub Application

## Overview
This test plan covers unit tests, integration tests, and end-to-end tests for the LankaJobsHub Spring Boot application. Tests will use JUnit 5, Mockito for mocking, Spring Boot Test for integration, and RestAssured for API testing. Since no existing test directory was found, we'll add src/test/java structure.

## 1. Unit Tests
Focus on individual components in isolation.

### Controllers
- HomeController: Test mappings for root and home pages.
- UserController: Test user registration, login, profile updates.
- JobController: Test job creation, listing, search.
- JobApplicationController: Test application submission, status checks.
- FileUploadController: Test file upload validation and storage.
- DashboardController: Test dashboard data aggregation.
- AnalyticsController: Test analytics calculations.

### Services
- UserService: Test user CRUD, authentication logic.
- JobService: Test job posting and matching algorithms.
- Other services: Similar isolated tests.

### Repositories
- Test CRUD operations with in-memory DB (H2).

## 2. Integration Tests
Test interactions between components.

- Controller-Service-Repository chain for each endpoint.
- Database integration with H2 or MySQL test profile.
- Security configurations and authentication flows.

## 3. End-to-End Tests
Simulate user journeys.

- User registration (CSRF token present) to job application flow.
- Admin dashboard access and analytics viewing.
- File upload and job search scenarios.
- Company management by Client Relations Executive (create/delete, CSRF protected).
- Job posting by management user with company selection.
- Use Selenium for UI if webapp has frontend, or API chains with RestAssured.

## Implementation Steps
- Add dependencies to pom.xml: junit-jupiter, mockito, spring-boot-starter-test, rest-assured, h2 (test scope).
- Create src/test/java mirroring main structure.
- Write tests progressively, aiming for 80% coverage.

## Tools and Coverage
- Use JaCoCo for coverage reports.
- Run with mvn test.