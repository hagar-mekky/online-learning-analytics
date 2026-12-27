-- CSV import folder placeholder.
-- Replace <CSV_FOLDER_PATH> with the folder that contains the CSV files
-- (Students.csv, Courses.csv, Enrollments.csv, Progress.csv, Feedback.csv),
-- e.g. 'C:\Users\hagar\OneDrive\Documents\New project\sql_import_ready_csv_int_ids\'

DELETE FROM dbo.Students;

BULK INSERT dbo.Students
FROM '<CSV_FOLDER_PATH>\Students.csv'
WITH
(
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDQUOTE = '"',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);

SELECT COUNT(*) AS StudentsCount
FROM dbo.Students;


DELETE FROM dbo.Courses;

BULK INSERT dbo.Courses
FROM '<CSV_FOLDER_PATH>\Courses.csv'
WITH
(
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDQUOTE = '"',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);


DELETE FROM dbo.Enrollments;

BULK INSERT dbo.Enrollments
FROM '<CSV_FOLDER_PATH>\Enrollments.csv'
WITH
(
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDQUOTE = '"',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);


DELETE FROM dbo.Progress;

BULK INSERT dbo.Progress
FROM '<CSV_FOLDER_PATH>\Progress.csv'
WITH
(
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDQUOTE = '"',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);

DELETE FROM dbo.Feedback;

BULK INSERT dbo.Feedback
FROM '<CSV_FOLDER_PATH>\Feedback.csv'
WITH
(
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDQUOTE = '"',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);


SELECT COUNT(*) AS InvalidEnrollmentStudentIDs
FROM dbo.Enrollments e
LEFT JOIN dbo.Students s
    ON e.StudentID = s.StudentID
WHERE s.StudentID IS NULL;

SELECT COUNT(*) AS InvalidEnrollmentCourseIDs
FROM dbo.Enrollments e
LEFT JOIN dbo.Courses c
    ON e.CourseID = c.CourseID
WHERE c.CourseID IS NULL;

SELECT COUNT(*) AS InvalidProgressEnrollIDs
FROM dbo.Progress p
LEFT JOIN dbo.Enrollments e
    ON p.EnrollID = e.EnrollID
WHERE e.EnrollID IS NULL;

SELECT COUNT(*) AS InvalidFeedbackEnrollIDs
FROM dbo.Feedback f
LEFT JOIN dbo.Enrollments e
    ON f.EnrollID = e.EnrollID
WHERE e.EnrollID IS NULL;


SELECT StudentID, COUNT(*) AS DuplicateCount
FROM dbo.Students
GROUP BY StudentID
HAVING COUNT(*) > 1;

SELECT CourseID, COUNT(*) AS DuplicateCount
FROM dbo.Courses
GROUP BY CourseID
HAVING COUNT(*) > 1;

SELECT EnrollID, COUNT(*) AS DuplicateCount
FROM dbo.Enrollments
GROUP BY EnrollID
HAVING COUNT(*) > 1;

SELECT ProgressID, COUNT(*) AS DuplicateCount
FROM dbo.Progress
GROUP BY ProgressID
HAVING COUNT(*) > 1;

SELECT FeedbackID, COUNT(*) AS DuplicateCount
FROM dbo.Feedback
GROUP BY FeedbackID
HAVING COUNT(*) > 1;

SELECT COUNT(*) AS MissingStudentsData
FROM dbo.Students
WHERE StudentName IS NULL
   OR Age IS NULL
   OR Gender IS NULL
   OR JoinDate IS NULL
   OR Country IS NULL;

SELECT COUNT(*) AS MissingCoursesData
FROM dbo.Courses
WHERE CourseName IS NULL
   OR Instructor IS NULL
   OR Category IS NULL
   OR DurationHrs IS NULL;

SELECT COUNT(*) AS MissingEnrollmentsData
FROM dbo.Enrollments
WHERE StudentID IS NULL
   OR CourseID IS NULL
   OR EnrollDate IS NULL
   OR CompletionStatus IS NULL;

SELECT COUNT(*) AS MissingProgressData
FROM dbo.Progress
WHERE EnrollID IS NULL
   OR ProgressDate IS NULL
   OR ProgressPercent IS NULL;

SELECT COUNT(*) AS MissingFeedbackData
FROM dbo.Feedback
WHERE EnrollID IS NULL
   OR Rating IS NULL
   OR Comments IS NULL
   OR FeedbackDate IS NULL;