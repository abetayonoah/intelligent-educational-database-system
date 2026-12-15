CREATE DATABASE Intelligent_Databse_Education_Systems;
USE Intelligent_Databse_Education_Systems;
CREATE TABLE Users (
    user_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE UserProfile (
    user_id INT UNSIGNED PRIMARY KEY,
    bio TEXT,
    preferences JSON,
    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE
);
CREATE TABLE Courses (
    course_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    description TEXT
);
CREATE TABLE Lessons (
    lesson_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    course_id INT UNSIGNED NOT NULL,
    lesson_title VARCHAR(150) NOT NULL,
    xml_content TEXT,
    FOREIGN KEY (course_id) REFERENCES Courses(course_id) ON DELETE CASCADE
);
CREATE TABLE Questions (
    question_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    lesson_id INT UNSIGNED NOT NULL,
    question_text TEXT NOT NULL,
    question_type VARCHAR(50),
    options JSON,
    FOREIGN KEY (lesson_id) REFERENCES Lessons(lesson_id) ON DELETE CASCADE
);
CREATE TABLE Answers (
    answer_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    question_id INT UNSIGNED NOT NULL,
    user_id INT UNSIGNED NOT NULL,
    answer_text TEXT,
    is_correct BOOLEAN,
    answered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (question_id) REFERENCES Questions(question_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE
);
CREATE TABLE Certificates (
    certificate_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id INT UNSIGNED NOT NULL,
    course_id INT UNSIGNED NOT NULL,
    issue_date DATE DEFAULT (CURRENT_DATE),
    certificate_code VARCHAR(100) UNIQUE NOT NULL,
    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES Courses(course_id) ON DELETE CASCADE
);

CREATE TABLE Tags (
    tag_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    tag_name VARCHAR(50) NOT NULL UNIQUE
);
CREATE TABLE CourseTags (
    course_id INT UNSIGNED NOT NULL,
    tag_id INT UNSIGNED NOT NULL,
    PRIMARY KEY (course_id, tag_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id) ON DELETE CASCADE,
    FOREIGN KEY (tag_id) REFERENCES Tags(tag_id) ON DELETE CASCADE
    );
    CREATE TABLE LessonEnrollment (
    user_id INT UNSIGNED NOT NULL,
    lesson_id INT UNSIGNED NOT NULL,
    enrollment_date DATE DEFAULT (CURRENT_DATE),
    PRIMARY KEY (user_id, lesson_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (lesson_id) REFERENCES Lessons(lesson_id) ON DELETE CASCADE
);
INSERT INTO Users (username, email) 
VALUES 
    ('user1', 'user1@example.com'),
    ('user2', 'user2@example.com'),
    ('user3', 'user3@example.com'),
    ('user4', 'user4@example.com'),
    ('user5', 'user5@example.com'),
    ('user6', 'user6@example.com'),
    ('user7', 'user7@example.com'),
    ('user8', 'user8@example.com'),
    ('user9', 'user9@example.com'),
    ('user10', 'user10@example.com'),
    ('user11', 'user11@example.com'),
    ('user12', 'user12@example.com'),
    ('user13', 'user13@example.com'),
    ('user14', 'user14@example.com'),
    ('user15', 'user15@example.com'),
    ('user16', 'user16@example.com'),
    ('user17', 'user17@example.com'),
    ('user18', 'user18@example.com'),
    ('user19', 'user19@example.com'),
    ('user20', 'user20@example.com');

INSERT INTO UserProfile (user_id, bio, preferences)
VALUES 
    (1, 'This is bio for user 1.', '{"notifications": "enabled", "theme": "dark", "language": "es"}'),
    (2, 'This is bio for user 2.', '{"notifications": "enabled", "theme": "light", "language": "fr"}'),
    (3, 'This is bio for user 3.', '{"notifications": "disabled", "theme": "light", "language": "fr"}'),
    (4, 'This is bio for user 4.', '{"notifications": "disabled", "theme": "light", "language": "fr"}'),
    (5, 'This is bio for user 5.', '{"notifications": "disabled", "theme": "dark", "language": "es"}'),
    (6, 'This is bio for user 6.', '{"notifications": "disabled", "theme": "light", "language": "en"}'),
    (7, 'This is bio for user 7.', '{"notifications": "enabled", "theme": "dark", "language": "fr"}'),
    (8, 'This is bio for user 8.', '{"notifications": "disabled", "theme": "dark", "language": "en"}'),
    (9, 'This is bio for user 9.', '{"notifications": "disabled", "theme": "dark", "language": "en"}'),
    (10, 'This is bio for user 10.', '{"notifications": "enabled", "theme": "dark", "language": "fr"}'),
    (11, 'This is bio for user 11.', '{"notifications": "enabled", "theme": "dark", "language": "es"}'),
    (12, 'This is bio for user 12.', '{"notifications": "disabled", "theme": "light", "language": "fr"}'),
    (13, 'This is bio for user 13.', '{"notifications": "disabled", "theme": "light", "language": "en"}'),
    (14, 'This is bio for user 14.', '{"notifications": "disabled", "theme": "light", "language": "es"}'),
    (15, 'This is bio for user 15.', '{"notifications": "disabled", "theme": "light", "language": "es"}'),
    (16, 'This is bio for user 16.', '{"notifications": "disabled", "theme": "light", "language": "es"}'),
    (17, 'This is bio for user 17.', '{"notifications": "enabled", "theme": "dark", "language": "en"}'),
    (18, 'This is bio for user 18.', '{"notifications": "disabled", "theme": "light", "language": "es"}'),
    (19, 'This is bio for user 19.', '{"notifications": "enabled", "theme": "light", "language": "en"}'),
    (20, 'This is bio for user 20.', '{"notifications": "disabled", "theme": "dark", "language": "es"}');

INSERT INTO Courses (course_name, description)
VALUES 
    ('Course 1', 'Description for course 1'),
    ('Course 2', 'Description for course 2'),
    ('Course 3', 'Description for course 3'),
    ('Course 4', 'Description for course 4'),
    ('Course 5', 'Description for course 5');

INSERT INTO Lessons (course_id, lesson_title, xml_content)
VALUES 
    (1, 'Lesson 1', '<lesson><title>Lesson 1</title><body>Content for lesson 1</body></lesson>'),
    (1, 'Lesson 2', '<lesson><title>Lesson 2</title><body>Content for lesson 2</body></lesson>'),
    (1, 'Lesson 3', '<lesson><title>Lesson 3</title><body>Content for lesson 3</body></lesson>'),
    (1, 'Lesson 4', '<lesson><title>Lesson 4</title><body>Content for lesson 4</body></lesson>'),
    (2, 'Lesson 5', '<lesson><title>Lesson 5</title><body>Content for lesson 5</body></lesson>'),
    (2, 'Lesson 6', '<lesson><title>Lesson 6</title><body>Content for lesson 6</body></lesson>'),
    (2, 'Lesson 7', '<lesson><title>Lesson 7</title><body>Content for lesson 7</body></lesson>'),
    (2, 'Lesson 8', '<lesson><title>Lesson 8</title><body>Content for lesson 8</body></lesson>'),
    (3, 'Lesson 9', '<lesson><title>Lesson 9</title><body>Content for lesson 9</body></lesson>'),
    (3, 'Lesson 10', '<lesson><title>Lesson 10</title><body>Content for lesson 10</body></lesson>'),
    (3, 'Lesson 11', '<lesson><title>Lesson 11</title><body>Content for lesson 11</body></lesson>'),
    (3, 'Lesson 12', '<lesson><title>Lesson 12</title><body>Content for lesson 12</body></lesson>'),
    (4, 'Lesson 13', '<lesson><title>Lesson 13</title><body>Content for lesson 13</body></lesson>'),
    (4, 'Lesson 14', '<lesson><title>Lesson 14</title><body>Content for lesson 14</body></lesson>'),
    (4, 'Lesson 15', '<lesson><title>Lesson 15</title><body>Content for lesson 15</body></lesson>'),
    (4, 'Lesson 16', '<lesson><title>Lesson 16</title><body>Content for lesson 16</body></lesson>'),
    (5, 'Lesson 17', '<lesson><title>Lesson 17</title><body>Content for lesson 17</body></lesson>'),
    (5, 'Lesson 18', '<lesson><title>Lesson 18</title><body>Content for lesson 18</body></lesson>'),
    (5, 'Lesson 19', '<lesson><title>Lesson 19</title><body>Content for lesson 19</body></lesson>'),
    (5, 'Lesson 20', '<lesson><title>Lesson 20</title><body>Content for lesson 20</body></lesson>');

INSERT INTO Tags (tag_name)
VALUES 
    ('Tag1'),
    ('Tag2'),
    ('Tag3'),
    ('Tag4'),
    ('Tag5'),
    ('Tag6'),
    ('Tag7'),
    ('Tag8'),
    ('Tag9'),
    ('Tag10');

INSERT INTO CourseTags (course_id, tag_id)
VALUES 
    (1, 4),
    (1, 5),
    (2, 1),
    (2, 3),
    (3, 2),
    (3, 4),
    (4, 1),
    (4, 3),
    (5, 2),
    (5, 4);

INSERT INTO LessonEnrollment (user_id, lesson_id)
VALUES 
    (1, 15), (1, 18),
    (2, 14), (2, 1),
    (3, 17), (3, 20),
    (4, 6), (4, 7),
    (5, 2), (5, 3),
    (6, 13), (6, 12),
    (7, 15), (7, 5),
    (8, 8), (8, 11),
    (9, 9), (9, 17),
    (10, 14), (10, 19),
    (11, 2), (11, 3),
    (12, 7), (12, 9),
    (13, 13), (13, 20),
    (14, 15), (14, 18),
    (15, 4), (15, 5);

INSERT INTO Questions (lesson_id, question_text, question_type)
VALUES 
    (1, 'What is lesson 1 about?', 'MCQ'),
    (2, 'What is lesson 2 about?', 'MCQ'),
    (3, 'What is lesson 3 about?', 'MCQ'),
    (4, 'What is lesson 4 about?', 'MCQ'),
    (5, 'What is lesson 5 about?', 'MCQ'),
    (6, 'What is lesson 6 about?', 'MCQ'),
    (7, 'What is lesson 7 about?', 'MCQ'),
    (8, 'What is lesson 8 about?', 'MCQ'),
    (9, 'What is lesson 9 about?', 'MCQ'),
    (10, 'What is lesson 10 about?', 'MCQ'),
    (11, 'What is lesson 11 about?', 'MCQ'),
    (12, 'What is lesson 12 about?', 'MCQ'),
    (13, 'What is lesson 13 about?', 'MCQ'),
    (14, 'What is lesson 14 about?', 'MCQ'),
    (15, 'What is lesson 15 about?', 'MCQ'),
    (16, 'What is lesson 16 about?', 'MCQ'),
    (17, 'What is lesson 17 about?', 'MCQ'),
    (18, 'What is lesson 18 about?', 'MCQ'),
    (19, 'What is lesson 19 about?', 'MCQ'),
    (20, 'What is lesson 20 about?', 'MCQ');

INSERT INTO Answers (user_id, question_id, answer_text)
VALUES 
    (1, 1, 'Answer for question 1'),
    (2, 2, 'Answer for question 2'),
    (3, 3, 'Answer for question 3'),
    (4, 4, 'Answer for question 4'),
    (5, 5, 'Answer for question 5'),
    (6, 6, 'Answer for question 6'),
    (7, 7, 'Answer for question 7'),
    (8, 8, 'Answer for question 8'),
    (9, 9, 'Answer for question 9'),
    (10, 10, 'Answer for question 10'),
    (11, 11, 'Answer for question 11'),
    (12, 12, 'Answer for question 12'),
    (13, 13, 'Answer for question 13'),
    (14, 14, 'Answer for question 14'),
    (15, 15, 'Answer for question 15'),
    (16, 16, 'Answer for question 16'),
    (17, 17, 'Answer for question 17'),
    (18, 18, 'Answer for question 18'),
    (19, 19, 'Answer for question 19'),
    (20, 20, 'Answer for question 20');


-- View 1: User performance
CREATE VIEW UserPerformanceView AS
SELECT 
    u.user_id,
    u.username,
    COUNT(DISTINCT a.answer_id) AS total_answers,
    SUM(a.is_correct) AS correct_answers,
    COUNT(DISTINCT c.certificate_id) AS certificates_earned
FROM Users u
LEFT JOIN Answers a ON u.user_id = a.user_id
LEFT JOIN Certificates c ON u.user_id = c.user_id
GROUP BY u.user_id, u.username;

-- View 2: Course engagement
CREATE VIEW CourseEngagementView AS
SELECT 
    c.course_id,
    c.course_name,
    COUNT(DISTINCT l.lesson_id) AS total_lessons,
    COUNT(DISTINCT q.question_id) AS total_questions,
    COUNT(DISTINCT le.user_id) AS total_enrollments
FROM Courses c
LEFT JOIN Lessons l ON c.course_id = l.course_id
LEFT JOIN Questions q ON l.lesson_id = q.lesson_id
LEFT JOIN LessonEnrollment le ON l.lesson_id = le.lesson_id
GROUP BY c.course_id, c.course_name;



-- DELETE queries --
DELETE FROM Certificates
WHERE certificate_code = 'CERT0001';

DELETE FROM Answers
WHERE is_correct = 0
AND question_id = 2;

DELETE FROM LessonEnrollment
WHERE user_id = 1 AND lesson_id = 1;


-- UPDATE Queries

UPDATE UserProfile
SET preferences = JSON_SET(preferences, '$.language', 'de')
WHERE user_id = 1;

UPDATE Questions
SET question_text = 'Updated: What is the capital of France?'
WHERE question_id = 1;

UPDATE Lessons
SET xml_content = REPLACE(xml_content, '<body>Content for lesson 1</body>', '<body>Updated lesson content here</body>')
WHERE lesson_id = 1;



-- Store Procedure

DELIMITER $$

CREATE PROCEDURE EnrollUserInLesson (
    IN p_user_id INT UNSIGNED,
    IN p_lesson_id INT UNSIGNED
)
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM LessonEnrollment
        WHERE user_id = p_user_id AND lesson_id = p_lesson_id
    ) THEN
        INSERT INTO LessonEnrollment (user_id, lesson_id, enrollment_date)
        VALUES (p_user_id, p_lesson_id, CURDATE());
    END IF;
END $$

DELIMITER $$
CREATE PROCEDURE SubmitAnswer (
    IN p_user_id INT UNSIGNED,
    IN p_question_id INT UNSIGNED,
    IN p_answer_text TEXT,
    IN p_is_correct BOOLEAN
)
BEGIN
    INSERT INTO Answers (question_id, user_id, answer_text, is_correct, answered_at)
    VALUES (p_question_id, p_user_id, p_answer_text, p_is_correct, NOW());
END $$

DELIMITER ;

CREATE TABLE CertificateLogs (
    log_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id INT UNSIGNED,
    course_id INT UNSIGNED,
    certificate_code VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    action_type VARCHAR(50) DEFAULT 'Issued'
);

DELIMITER $$

CREATE TRIGGER LogCertificateIssuance
BEFORE INSERT ON Certificates
FOR EACH ROW
BEGIN
    INSERT INTO CertificateLogs (user_id, course_id, certificate_code, action_type)
    VALUES (NEW.user_id, NEW.course_id, NEW.certificate_code, 'Issued');
END $$

DELIMITER ;

-- 🔧 Index Optimization Section --

-- Index on username for fast lookups
CREATE INDEX idx_username ON Users(username);

-- Index on course_name for faster course searches
CREATE INDEX idx_course_name ON Courses(course_name);

-- Index on lesson_id in LessonEnrollment to speed up filtering
CREATE INDEX idx_lesson_id ON LessonEnrollment(lesson_id);

-- Index on question_id in Answers for analytics
CREATE INDEX idx_question_id ON Answers(question_id);

-- Index on user_id in Certificates to optimize lookups
CREATE INDEX idx_user_certificate ON Certificates(user_id);




-- JSON preference filter
SELECT u.user_id, u.username,
       up.preferences->>'$.language' AS language
FROM Users u
JOIN UserProfile up ON u.user_id = up.user_id
WHERE JSON_UNQUOTE(JSON_EXTRACT(up.preferences, '$.language')) = 'en';

-- XML title extraction (simplified fallback)
SELECT lesson_id, lesson_title,
       SUBSTRING_INDEX(SUBSTRING_INDEX(xml_content, '<title>', -1), '</title>', 1) AS extracted_title
FROM Lessons;

-- Window function: rank users by correct answers
SELECT u.user_id, u.username,
       SUM(a.is_correct) AS correct_count,
       RANK() OVER (ORDER BY SUM(a.is_correct) DESC) AS performance_rank
FROM Users u
JOIN Answers a ON u.user_id = a.user_id
GROUP BY u.user_id, u.username;

-- Top enrolled courses
SELECT c.course_id, c.course_name,
       COUNT(DISTINCT le.user_id) AS total_enrolled
FROM Courses c
JOIN Lessons l ON c.course_id = l.course_id
JOIN LessonEnrollment le ON l.lesson_id = le.lesson_id
GROUP BY c.course_id, c.course_name
ORDER BY total_enrolled DESC
LIMIT 5;

-- ML-ready user dataset
SELECT u.user_id,
       COUNT(DISTINCT le.lesson_id) AS lessons_enrolled,
       COUNT(DISTINCT a.answer_id) AS total_answers,
       SUM(a.is_correct) AS correct_answers,
       COUNT(DISTINCT c.course_id) AS courses_completed
FROM Users u
LEFT JOIN LessonEnrollment le ON u.user_id = le.user_id
LEFT JOIN Answers a ON u.user_id = a.user_id
LEFT JOIN Certificates c ON u.user_id = c.user_id
GROUP BY u.user_id;
