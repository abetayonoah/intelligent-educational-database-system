# Intelligent Educational Database System (SQL, MySQL, Python)

## Project Overview
This project involved the design and implementation of an intelligent relational database system for an online educational platform. The system supports user management, course delivery, lesson tracking, performance assessment, certificate issuance, and structured analytics.

It was designed to simulate a production-level e-learning backend while also supporting downstream analytical and machine learning use cases. :contentReference[oaicite:1]{index=1}

## Tools & Technologies
- MySQL
- SQL (DDL, DML, DQL)
- Python
- JSON data handling
- XML content parsing
- Stored procedures
- Triggers
- Views
- Index optimization

## Database Design
The database schema includes more than 10 normalized tables, including:

- Users
- UserProfile
- Courses
- Lessons
- Questions
- Answers
- Certificates
- Tags
- CourseTags
- LessonEnrollment

The schema was designed with primary keys, foreign keys, indexing, and integrity constraints to ensure consistency and efficient querying. 

## Semi-Structured Data Support
The system also integrates semi-structured data:

- **JSON** was used in the `UserProfile` table for user preferences and in the `Questions` table for multiple-choice options
- **XML** was used in the `Lessons` table to store structured lesson content

This design reflects real-world educational systems where structured and semi-structured data coexist. 

## Key Features
The project supports:

- Course enrollment tracking
- Lesson and quiz management
- Certificate issuance
- User performance analysis
- Course engagement analysis
- Analytics-ready dataset extraction

## SQL Components Implemented

### Views
Two analytical views were created:

- `UserPerformanceView` to summarize answers, correct responses, and certificates per user
- `CourseEngagementView` to summarize lessons, questions, and enrollments per course 

### Stored Procedures
Two procedures were implemented:

- `EnrollUserInLesson`
- `SubmitAnswer`

These automate common educational platform operations. 

### Trigger
A trigger named `LogCertificateIssuance` was created to automatically insert a log record into `CertificateLogs` whenever a new certificate is issued. 

### Index Optimization
Indexes were added to improve performance on key lookup and analytics fields such as:

- username
- course_name
- lesson_id
- question_id
- user_id in certificates :contentReference[oaicite:7]{index=7}

## Advanced Queries and Analytics
The system includes advanced SQL queries for:

- filtering JSON preferences by language
- extracting XML lesson titles
- ranking users with window functions
- identifying top enrolled courses
- producing an ML-ready user-level dataset

These queries support both reporting and predictive analytics workflows. 

## Analytics Extension
An aggregated dataset was also engineered for downstream analytics with fields such as:

- user_id
- lessons_enrolled
- total_answers
- correct_answers
- courses_completed

This supports future use cases such as user engagement modeling, dropout prediction, and clustering using Python or R. 

## Project Context
This project was completed as part of a SQL Databases course. It was a group project, and I contributed to the database design, SQL logic, analytics components, and overall report development.
