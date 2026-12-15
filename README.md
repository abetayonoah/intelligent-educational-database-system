
# Intelligent Educational Database System

![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-336791?style=for-the-badge)
![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Pandas](https://img.shields.io/badge/Pandas-150458?style=for-the-badge&logo=pandas&logoColor=white)
![Jupyter](https://img.shields.io/badge/Jupyter-F37626?style=for-the-badge&logo=jupyter&logoColor=white)
![JSON](https://img.shields.io/badge/JSON-000000?style=for-the-badge&logo=json&logoColor=white)
![XML](https://img.shields.io/badge/XML-E37933?style=for-the-badge)
![Data Analytics](https://img.shields.io/badge/Data_Analytics-217346?style=for-the-badge)

## Project Overview

The Intelligent Educational Database System is an end-to-end relational database project designed to simulate the backend operations of an online learning platform.

The system integrates structured and semi-structured data to support user management, educational content delivery, lesson enrollment, quiz assessments, certificate issuance, and analytical reporting.

Using MySQL, advanced SQL techniques, and Python integration, the project demonstrates how relational databases can support both operational processes and downstream business intelligence and predictive analytics workflows.

---

## Business Problem

Online educational platforms generate substantial amounts of data relating to student activity, course engagement, assessments, and learning outcomes.

Without a well-designed database, organizations may experience:

- Data redundancy and inconsistency.
- Difficulty tracking student performance.
- Inefficient reporting and data retrieval.
- Limited visibility into course engagement.
- Challenges in managing certificate issuance.
- Difficulty preparing datasets for advanced analytics.

This project addresses these challenges through a centralized relational database architecture with automated operations and analytical capabilities.

---

## Project Objectives

- Design a relational database for an online educational platform.
- Establish relationships between users, courses, lessons, and assessments.
- Maintain data integrity through primary keys, foreign keys, and constraints.
- Integrate JSON and XML content within a relational database.
- Automate recurring database operations using stored procedures and triggers.
- Develop analytical views for performance and engagement reporting.
- Implement advanced SQL queries and indexing strategies.
- Integrate MySQL with Python for data extraction and visualization.
- Prepare user-level datasets for future machine learning applications.

---

## Project at a Glance

| Component | Implementation |
|---|---:|
| Physical database tables | 11 |
| Analytical views | 2 |
| Stored procedures | 2 |
| Database triggers | 1 |
| Explicit index definitions | 5 |
| Synthetic users | 20 |
| User profiles | 20 |
| Courses | 5 |
| Lessons | 20 |
| Initial questions | 20 |
| Initial answers | 20 |
| Tags | 10 |
| Initial lesson enrollment records | 30 |

The figures above are based on the supplied SQL source code. The dataset is synthetic and was created for academic demonstration purposes.

---

## Tools and Technologies

| Technology | Application |
|---|---|
| MySQL | Relational database management |
| SQL | Database creation, manipulation, and querying |
| Python | Database connectivity and analytical processing |
| Pandas | Data extraction and transformation |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| Jupyter Notebook | Interactive analytical development |
| JSON | Semi-structured user preferences and question options |
| XML | Structured educational lesson content |
| Draw.io | Entity-relationship modeling |

---

## System Architecture

The project follows a layered architecture that connects operational data management with analytical reporting.

```mermaid
flowchart TD
    A[Educational Platform Data] --> B[MySQL Relational Database]
    B --> C[Tables and Integrity Constraints]
    B --> D[JSON and XML Content]
    C --> E[Stored Procedures and Triggers]
    C --> F[Analytical Views and SQL Queries]
    D --> F
    F --> G[Python and Pandas Integration]
    G --> H[Data Analysis and Visualization]
    G --> I[Analytics-Ready Dataset]
    I --> J[Future Machine Learning Applications]
```

---

## Database Design

The database consists of 11 physical tables designed to support educational platform operations.

| Table | Purpose |
|---|---|
| Users | Stores user account information |
| UserProfile | Stores user biographies and preferences |
| Courses | Maintains course information |
| Lessons | Stores educational lessons and XML content |
| Questions | Maintains assessment questions |
| Answers | Records user responses and correctness |
| Certificates | Stores issued certificates |
| Tags | Maintains course classification labels |
| CourseTags | Resolves course-to-tag relationships |
| LessonEnrollment | Records user enrollment in lessons |
| CertificateLogs | Maintains certificate issuance logs |

### Entity-Relationship Diagram

The original database design establishes relationships between users, educational content, assessments, enrollments, and certifications.

![Entity Relationship Diagram](database-erd.png)

The original ER diagram represents the core database entities. The CertificateLogs table was added as part of the certificate auditing implementation.

### Database Relationships

| Relationship | Cardinality |
|---|---|
| Users to UserProfile | One-to-zero-or-one |
| Courses to Lessons | One-to-many |
| Lessons to Questions | One-to-many |
| Questions to Answers | One-to-many |
| Users to Answers | One-to-many |
| Users to Certificates | One-to-many |
| Courses to Certificates | One-to-many |
| Users to Lessons | Many-to-many |
| Courses to Tags | Many-to-many |

Many-to-many relationships are resolved using junction tables, including LessonEnrollment and CourseTags.

### Data Integrity and Normalization

The relational design applies normalization principles to reduce redundancy and maintain consistency.

Key mechanisms include:

- Primary keys.
- Foreign keys.
- Composite primary keys.
- Unique constraints.
- NOT NULL constraints.
- Cascading deletes.
- Auto-incrementing identifiers.
- Default timestamps and dates.

---

## SQL Language Coverage

### Data Definition Language (DDL)

DDL was used to establish the database schema, tables, constraints, views, procedures, triggers, and indexes.

```sql
CREATE TABLE LessonEnrollment (
    user_id INT UNSIGNED NOT NULL,
    lesson_id INT UNSIGNED NOT NULL,
    enrollment_date DATE DEFAULT (CURRENT_DATE),
    PRIMARY KEY (user_id, lesson_id),
    FOREIGN KEY (user_id)
        REFERENCES Users(user_id)
        ON DELETE CASCADE,
    FOREIGN KEY (lesson_id)
        REFERENCES Lessons(lesson_id)
        ON DELETE CASCADE
);
```

The composite primary key prevents duplicate enrollment records for the same user and lesson.

### Data Manipulation Language (DML)

DML operations were implemented to insert, update, and delete educational records.

```sql
UPDATE UserProfile
SET preferences = JSON_SET(
    preferences,
    '$.language',
    'de'
)
WHERE user_id = 1;
```

This query demonstrates how individual attributes within a JSON document can be modified directly using SQL.

### Data Query Language (DQL)

DQL was used to retrieve, aggregate, and analyze educational data through joins, filtering, grouping, and window functions.

```sql
SELECT
    c.course_id,
    c.course_name,
    COUNT(DISTINCT le.user_id) AS total_enrolled
FROM Courses c
JOIN Lessons l
    ON c.course_id = l.course_id
JOIN LessonEnrollment le
    ON l.lesson_id = le.lesson_id
GROUP BY c.course_id, c.course_name
ORDER BY total_enrolled DESC
LIMIT 5;
```

This query identifies courses with the highest number of distinct enrolled users.

---

## Semi-Structured Data Integration

### JSON Data

JSON was incorporated to support flexible attributes that do not require separate relational columns.

Applications include:

- User language preferences.
- Notification settings.
- Interface theme preferences.
- Multiple-choice question options.

Example JSON structure:

```json
{
    "notifications": "enabled",
    "theme": "dark",
    "language": "en"
}
```

Example SQL query:

```sql
SELECT
    u.user_id,
    u.username,
    up.preferences->>'$.language' AS language
FROM Users u
JOIN UserProfile up
    ON u.user_id = up.user_id
WHERE JSON_UNQUOTE(
    JSON_EXTRACT(up.preferences, '$.language')
) = 'en';
```

### XML Data

XML-formatted content was stored in the Lessons table using a TEXT column.

```xml
<lesson>
    <title>Lesson 1</title>
    <body>Content for lesson 1</body>
</lesson>
```

The SQL implementation demonstrates simplified XML title extraction using string functions.

```sql
SELECT
    lesson_id,
    lesson_title,
    SUBSTRING_INDEX(
        SUBSTRING_INDEX(xml_content, '<title>', -1),
        '</title>',
        1
    ) AS extracted_title
FROM Lessons;
```

This demonstrates how relational databases can accommodate structured and semi-structured educational content.

---

## Database Automation

### Stored Procedures

Two stored procedures were implemented to automate recurring database operations.

| Procedure | Function |
|---|---|
| EnrollUserInLesson | Registers users for lessons while checking for existing enrollments |
| SubmitAnswer | Records assessment responses, correctness, and submission timestamps |

Example procedure:

```sql
DELIMITER $$

CREATE PROCEDURE EnrollUserInLesson (
    IN p_user_id INT UNSIGNED,
    IN p_lesson_id INT UNSIGNED
)
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM LessonEnrollment
        WHERE user_id = p_user_id
          AND lesson_id = p_lesson_id
    ) THEN
        INSERT INTO LessonEnrollment (
            user_id,
            lesson_id,
            enrollment_date
        )
        VALUES (
            p_user_id,
            p_lesson_id,
            CURDATE()
        );
    END IF;
END $$

DELIMITER ;
```

### Database Trigger

The LogCertificateIssuance trigger automatically creates an audit record when a certificate is inserted.

```sql
DELIMITER $$

CREATE TRIGGER LogCertificateIssuance
BEFORE INSERT ON Certificates
FOR EACH ROW
BEGIN
    INSERT INTO CertificateLogs (
        user_id,
        course_id,
        certificate_code,
        action_type
    )
    VALUES (
        NEW.user_id,
        NEW.course_id,
        NEW.certificate_code,
        'Issued'
    );
END $$

DELIMITER ;
```

This provides a foundation for certificate issuance monitoring and auditability.

---

## Analytical Views

Two analytical views were created to simplify recurring reporting operations.

### UserPerformanceView

Designed to summarize:

- User identification.
- Total answers submitted.
- Correct answers.
- Certificates earned.

### CourseEngagementView

Designed to summarize:

- Course identification.
- Total lessons.
- Total assessment questions.
- Distinct enrolled users.

These views provide reusable data structures for educational reporting and business intelligence applications.

---

## Advanced SQL Analytics

The project demonstrates advanced analytical querying techniques, including:

- INNER JOIN and LEFT JOIN operations.
- Subqueries and conditional logic.
- GROUP BY and aggregate functions.
- DISTINCT counting.
- JSON extraction and filtering.
- XML title extraction.
- Window functions.
- Ranking and ordered results.
- User-level feature aggregation.

### Student Performance Ranking

```sql
SELECT
    u.user_id,
    u.username,
    SUM(a.is_correct) AS correct_count,
    RANK() OVER (
        ORDER BY SUM(a.is_correct) DESC
    ) AS performance_rank
FROM Users u
JOIN Answers a
    ON u.user_id = a.user_id
GROUP BY u.user_id, u.username;
```

This query demonstrates the use of SQL window functions to rank students according to recorded correct answers.

---

## Database Indexing

Five explicit index definitions were included in the original SQL implementation.

| Index | Intended Purpose |
|---|---|
| idx_username | User account lookup |
| idx_course_name | Course searches |
| idx_lesson_id | Lesson enrollment filtering |
| idx_question_id | Assessment analysis |
| idx_user_certificate | User certificate lookup |

These indexes demonstrate database performance considerations.

Further evaluation using EXPLAIN and query execution benchmarks would be required to quantify performance improvements and identify redundant indexes.

---

## SQL and Python Integration

The project includes a Jupyter Notebook demonstrating connectivity between MySQL and Python.

The integration workflow consists of:

1. Establishing a MySQL database connection.
2. Executing SQL queries.
3. Loading query results into Pandas DataFrames.
4. Performing descriptive analysis.
5. Visualizing educational engagement metrics.

Python provides an additional analytical layer that can support reporting, exploratory data analysis, and future predictive modeling.

---

## Data Analytics and Visualizations

The accompanying analytics notebook demonstrates educational reporting using illustrative sample data.

### 1. User Completion Rates

![User Completion Rates](user-completion-rates.png)

Illustrates how completion metrics can be compared across users.

### 2. Lesson Completion Progress

![Lesson Completion Progress](lesson-completion-progress.png)

Demonstrates visualization of lesson-level progress.

### 3. Student Answer Accuracy

![Student Answer Accuracy](student-answer-accuracy.png)

Illustrates how assessment accuracy can be compared across students.

These visualizations demonstrate potential reporting applications rather than validated findings from a live educational platform.

---

## Analytics-Ready Dataset

An aggregated user-level SQL query was developed to support downstream analytics.

| Feature | Description |
|---|---|
| user_id | Unique user identifier |
| lessons_enrolled | Number of distinct enrolled lessons |
| total_answers | Number of distinct submitted answers |
| correct_answers | Recorded correct responses |
| courses_completed | Distinct courses associated with issued certificates |

Potential downstream applications include:

- Student engagement analysis.
- Learner segmentation.
- Dropout risk prediction.
- Course recommendation systems.
- Student performance forecasting.

The current project focuses on database design and feature extraction. Predictive machine learning models have not been trained or evaluated.

---

## Business Applications

| Application | Potential Business Value |
|---|---|
| Student performance monitoring | Identify learners who may require additional support |
| Course engagement analysis | Evaluate participation across educational content |
| Certificate management | Maintain structured certification records |
| Educational reporting | Support administrators with reusable analytical queries |
| Content optimization | Inform future course improvement decisions |
| Predictive analytics | Establish a foundation for future learner behavior modeling |

---

## Repository Structure

```text
intelligent-educational-database-system/
│
├── README.md
├── educational-database.sql
├── educational-data-analytics.ipynb
├── sql-python-integration.ipynb
├── database-erd.drawio
├── database-erd.png
├── project-report.pdf
├── project-presentation.pptx
├── user-completion-rates.png
├── lesson-completion-progress.png
└── student-answer-accuracy.png
```

---

## How to Run the Project

### Prerequisites

- MySQL Server 8.0 or later
- MySQL Workbench or a compatible SQL client
- Python 3
- Jupyter Notebook

### Step 1: Clone the Repository

```bash
git clone https://github.com/abetayonoah/intelligent-educational-database-system.git

cd intelligent-educational-database-system
```

### Step 2: Initialize the Database

Open `educational-database.sql` in MySQL Workbench and execute the script against a fresh local MySQL environment.

The original script creates a database named:

```sql
Intelligent_Databse_Education_Systems
```

The original database identifier is retained for compatibility with the supplied implementation.

The script contains schema definitions, synthetic data, demonstration updates and deletes, analytical views, procedures, triggers, indexes, and analytical queries.

### Step 3: Install Python Dependencies

```bash
pip install mysql-connector-python pandas matplotlib seaborn notebook
```

### Step 4: Configure Database Connectivity

Open `sql-python-integration.ipynb` and configure the connection settings for your local MySQL instance.

Use local credentials and avoid committing passwords or other sensitive information to GitHub.

### Step 5: Run the Analytical Notebooks

```bash
jupyter notebook
```

Open the following notebooks:

- `sql-python-integration.ipynb`
- `educational-data-analytics.ipynb`

Execute the cells to explore database connectivity, analytical processing, and illustrative visualizations.

---

## Project Limitations

- The database uses a small synthetic dataset rather than production educational records.
- Initial answer records do not populate all correctness values.
- Aggregations involving multiple one-to-many relationships require additional validation to prevent inflated totals.
- Some explicit indexes may overlap with indexes created by existing constraints.
- XML extraction relies on simplified string operations.
- Certificate issuance is recorded but does not automatically validate course completion eligibility.
- Database performance has not been benchmarked at production scale.
- The visualization notebook uses illustrative data.
- Machine learning applications remain proposed extensions.

---

## Future Enhancements

- Expand the synthetic dataset with realistic assessment and completion records.
- Improve analytical aggregation using pre-aggregated subqueries or common table expressions.
- Add automated database integrity and procedure tests.
- Evaluate index efficiency using EXPLAIN and execution benchmarks.
- Implement role-based database access controls.
- Introduce secure credential management.
- Implement automated certificate eligibility validation.
- Develop interactive Power BI or Tableau dashboards.
- Build student engagement and dropout prediction models.
- Develop a web-based application or API for educational platform operations.

---

## Individual Contributions

This project was completed collaboratively as part of a graduate-level SQL Databases course.

My primary responsibility was Database Design and SQL Development.

My contributions included:

- Collaborating on the entity-relationship diagram.
- Developing SQL DDL and DML scripts.
- Implementing relational database components.
- Contributing to analytical views.
- Developing stored procedures and triggers.
- Assisting with analytics-ready dataset preparation.
- Supporting SQL syntax validation and debugging.

The project reflects collaborative database development, analytical problem-solving, and technical documentation.

---

## Academic Context

| Item | Details |
|---|---|
| Program | Master of Data Analytics |
| Institution | University of Niagara Falls Canada |
| Course | CPSC500 – SQL Databases |
| Instructor | Dr. Sundus Shanef |
| Project Type | Collaborative Academic Project |
| Primary Role | Database Design and SQL Development |

---

## Project Documentation

- [SQL Source Code](educational-database.sql)
- [Original ER Diagram](database-erd.drawio)
- [SQL and Python Integration Notebook](sql-python-integration.ipynb)
- [Educational Analytics Notebook](educational-data-analytics.ipynb)
- [Final Project Report](project-report.pdf)
- [Project Presentation](project-presentation.pptx)

---

## References

- MySQL Documentation: https://dev.mysql.com/doc/
- Python Documentation: https://docs.python.org/3/
- Pandas Documentation: https://pandas.pydata.org/docs/
- Matplotlib Documentation: https://matplotlib.org/stable/
- Seaborn Documentation: https://seaborn.pydata.org/
- Draw.io: https://www.drawio.com/

---

## Author

**Abe Tayo Noah**

Master of Data Analytics

Data Analytics | Business Intelligence | SQL | Python | Machine Learning

[GitHub Profile](https://github.com/abetayonoah)

---

If you find this project useful, consider giving the repository a star.
