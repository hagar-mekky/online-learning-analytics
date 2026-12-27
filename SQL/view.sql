CREATE VIEW vw_StudentProgress AS
WITH LatestProgress AS (
    SELECT
        p.EnrollID,
        p.ProgressDate,
        p.ProgressPercent,
        ROW_NUMBER() OVER (
            PARTITION BY p.EnrollID
            ORDER BY p.ProgressDate DESC, p.ProgressID DESC
        ) AS rn
    FROM dbo.Progress p
)
SELECT
    s.StudentID,
    s.StudentName,
    c.CourseID,
    c.CourseName,
    c.Category,
    e.EnrollID,
    e.EnrollDate,
    e.CompletionStatus,
    lp.ProgressDate AS LatestProgressDate,
    lp.ProgressPercent AS LatestProgressPercent
FROM dbo.Students s
JOIN dbo.Enrollments e
    ON s.StudentID = e.StudentID
JOIN dbo.Courses c
    ON e.CourseID = c.CourseID
JOIN LatestProgress lp
    ON e.EnrollID = lp.EnrollID
WHERE lp.rn = 1;


CREATE VIEW vw_CourseFeedback AS
SELECT
    c.CourseID,
    c.CourseName,
    c.Instructor,
    c.Category,
    c.DurationHrs,
    AVG(CAST(f.Rating AS FLOAT)) AS AverageRating,
    COUNT(f.FeedbackID) AS FeedbackCount,
    COUNT(DISTINCT e.EnrollID) AS EnrollmentCount,
    COUNT(DISTINCT CASE 
        WHEN e.CompletionStatus = 'Completed' THEN e.EnrollID 
    END) AS CompletedCount,
    CAST(
        COUNT(DISTINCT CASE
            WHEN e.CompletionStatus = 'Completed' THEN e.EnrollID
        END) * 100.0 / NULLIF(COUNT(DISTINCT e.EnrollID), 0)
        AS DECIMAL(5,2)
    ) AS CompletionRate
FROM dbo.Courses c
LEFT JOIN dbo.Enrollments e
    ON c.CourseID = e.CourseID
LEFT JOIN dbo.Feedback f
    ON e.EnrollID = f.EnrollID
GROUP BY
    c.CourseID,
    c.CourseName,
    c.Instructor,
    c.Category,
    c.DurationHrs;

SELECT TOP 10 *
FROM vw_CourseFeedback;


SELECT *
FROM vw_StudentProgress;


SELECT *
FROM vw_CourseFeedback;