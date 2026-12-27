CREATE DATABASE OnlineLearningDB;
GO

USE OnlineLearningDB;
GO

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Age INT,
    Gender VARCHAR(10),
    JoinDate DATE,
    Country VARCHAR(50)
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(150),
    Instructor VARCHAR(100),
    Category VARCHAR(50),
    DurationHrs INT
);

CREATE TABLE Enrollments (
    EnrollID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollDate DATE,
    CompletionStatus VARCHAR(20),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

CREATE TABLE Progress (
    ProgressID INT PRIMARY KEY,
    EnrollID INT,
    ProgressDate DATE,
    ProgressPercent INT,
    FOREIGN KEY (EnrollID) REFERENCES Enrollments(EnrollID)
);

CREATE TABLE Feedback (
    FeedbackID INT PRIMARY KEY,
    EnrollID INT,
    Rating INT,
    Comments VARCHAR(500),
    FeedbackDate DATE,
    FOREIGN KEY (EnrollID) REFERENCES Enrollments(EnrollID)
);