-- ============================================
-- SCHOOL MANAGEMENT SYSTEM DATABASE SCHEMA
-- ============================================

-- Create Database
CREATE DATABASE schoolMS;
USE schoolMS;

-- ============================================
-- TABLE: Students
-- ============================================
CREATE TABLE Students (
    studentID INT AUTO_INCREMENT PRIMARY KEY,
    firstName VARCHAR(50) NOT NULL,
    lastName VARCHAR(50) NOT NULL,
    dateOfBirth DATE NOT NULL,
    gender ENUM('Male', 'Female') NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    admissionDate DATE NOT NULL
);

-- ============================================
-- TABLE: Teachers
-- ============================================
CREATE TABLE Teachers (
    teacherID INT AUTO_INCREMENT PRIMARY KEY,
    firstName VARCHAR(50) NOT NULL,
    lastName VARCHAR(50) NOT NULL,
    subjectSpecialization VARCHAR(100),
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20)
);

-- ============================================
-- TABLE: Classes (e.g., Grade 1, Grade 2)
-- ============================================
CREATE TABLE Classes (
    classID INT AUTO_INCREMENT PRIMARY KEY,
    className VARCHAR(50) NOT NULL UNIQUE,
    teacherID INT,
    FOREIGN KEY (teacherID) REFERENCES Teachers(teacherID)
);

-- ============================================
-- TABLE: Enrollments (Many-to-Many: Students ↔ Classes)
-- ============================================
CREATE TABLE Enrollments (
    enrollmentID INT AUTO_INCREMENT PRIMARY KEY,
    studentID INT NOT NULL,
    classID INT NOT NULL,
    enrollmentDate DATE NOT NULL,

    FOREIGN KEY (studentID) REFERENCES Students(studentID),
    FOREIGN KEY (classID) REFERENCES Classes(classID),

    UNIQUE(studentID, classID)  -- A student can't enroll in the same class twice
);

-- ============================================
-- TABLE: Subjects
-- ============================================
CREATE TABLE Subjects (
    subjectID INT AUTO_INCREMENT PRIMARY KEY,
    subjectName VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

-- ============================================
-- TABLE: ClassSubjects (Many-to-Many: Classes ↔ Subjects)
-- ============================================
CREATE TABLE ClassSubjects (
    classID INT NOT NULL,
    subjectID INT NOT NULL,

    PRIMARY KEY (classID, subjectID),

    FOREIGN KEY (classID) REFERENCES Classes(classID),
    FOREIGN KEY (subjectID) REFERENCES Subjects(subjectID)
);

-- ============================================
-- TABLE: Exams
-- ============================================
CREATE TABLE Exams (
    examID INT AUTO_INCREMENT PRIMARY KEY,
    examName VARCHAR(100) NOT NULL,
    subjectID INT NOT NULL,
    examDate DATE NOT NULL,

    FOREIGN KEY (subjectID) REFERENCES Subjects(subjectID)
);

-- ============================================
-- TABLE: Scores (Students' exam results)
-- ============================================
CREATE TABLE Scores (
    scoreID INT AUTO_INCREMENT PRIMARY KEY,
    studentID INT NOT NULL,
    examID INT NOT NULL,
    score DECIMAL(5,2) NOT NULL,

    FOREIGN KEY (studentID) REFERENCES Students(studentID),
    FOREIGN KEY (examID) REFERENCES Exams(examID),

    UNIQUE(studentID, examID)    -- Student gets only one score per exam
);

-- ============================================
-- TABLE: Parents (One-to-One example)
-- ============================================
CREATE TABLE Parents (
    parentID INT AUTO_INCREMENT PRIMARY KEY,
    studentID INT UNIQUE NOT NULL, -- one-to-one with student
    fatherName VARCHAR(100),
    motherName VARCHAR(100),
    phone VARCHAR(20),
    address VARCHAR(255),

    FOREIGN KEY (studentID) REFERENCES Students(studentID)
);

-- ============================================
-- TABLE: Attendance
-- ============================================
CREATE TABLE Attendance (
    attendanceID INT AUTO_INCREMENT PRIMARY KEY,
    studentID INT NOT NULL,
    classID INT NOT NULL,
    attendanceDate DATE NOT NULL,
    status ENUM('Present','Absent','Late') NOT NULL,

    FOREIGN KEY (studentID) REFERENCES Students(studentID),
    FOREIGN KEY (classID) REFERENCES Classes(classID)
);

