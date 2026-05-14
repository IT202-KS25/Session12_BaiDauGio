CREATE DATABASE StudentDB;
USE StudentDB;

-- 1. Bảng Khoa
CREATE TABLE Department (
    DeptID VARCHAR(5) PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL
);

-- 2. Bảng SinhVien
CREATE TABLE Student (
    StudentID VARCHAR(6) PRIMARY KEY,
    FullName VARCHAR(50),
    Gender VARCHAR(10),
    BirthDate DATE,
    DeptID VARCHAR(5),
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

-- 3. Bảng MonHoc
CREATE TABLE Course (
    CourseID VARCHAR(6) PRIMARY KEY,
    CourseName VARCHAR(50),
    Credits INT
);

-- 4. Bảng DangKy
CREATE TABLE Enrollment (
    StudentID VARCHAR(6),
    CourseID VARCHAR(6),
    Score DECIMAL(4,2), 
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

-- Chèn dữ liệu mẫu
INSERT INTO Department VALUES
('IT','Information Technology'),
('BA','Business Administration'),
('ACC','Accounting');

INSERT INTO Student VALUES
('S00001','Nguyen An','Male','2003-05-10','IT'),
('S00002','Tran Binh','Male','2003-06-15','IT'),
('S00003','Le Hoa','Female','2003-08-20','BA'),
('S00004','Pham Minh','Male','2002-12-12','ACC'),
('S00005','Vo Lan','Female','2003-03-01','IT'),
('S00006','Do Hung','Male','2002-11-11','BA'),
('S00007','Nguyen Mai','Female','2003-07-07','ACC'),
('S00008','Tran Phuc','Male','2003-09-09','IT');

INSERT INTO Course (CourseID, CourseName, Credits) VALUES ('CS101', 'C Programming', 3), 
('CS102', 'Database Management', 4),
 ('BA201', 'Principles of Marketing', 3), 
('ACC301', 'Financial Accounting', 3),
 ('CS103', 'Java Programming', 4); 

INSERT INTO Enrollment (StudentID, CourseID, Score) VALUES
-- Sinh viên IT học lập trình và cơ sở dữ liệu
('S00001', 'CS101', 8.5),
('S00001', 'CS102', 7.0),
('S00002', 'CS101', 9.0),
('S00002', 'CS103', 8.0),
('S00005', 'CS102', 6.5),
('S00008', 'CS101', 7.5),

-- Sinh viên BA học Marketing
('S00003', 'BA201', 8.0),
('S00006', 'BA201', 7.5),

-- Sinh viên ACC học Kế toán
('S00004', 'ACC301', 9.5),
('S00007', 'ACC301', 8.0);



-- ====== Câu 1 =====
-- DROP VIEW view_student_basic
CREATE VIEW view_student_basic AS
	SELECT s.studentID, s.FullName, d.DeptName
    FROM Student s
    JOIN Department d ON d.DeptID = s.DeptID
    ORDER BY studentID;
    
-- ====== Câu 2 =====
CREATE INDEX idx_FullName ON Student(FullName);

-- ====== Câu 3 =====
DROP PROCEDURE get_students_IT;
DELIMITER //
CREATE PROCEDURE get_students_IT ()
BEGIN

	SELECT s.StudentID, s.FullName, s.Gender, s.BirthDate, s.DeptID, d.DeptName 
    FROM student s
    JOIN Department d ON d.DeptID = s.DeptID
    WHERE d.DeptID = 'IT';
    
END //

DELIMITER ;

CALL get_students_IT;


-- ====== Câu 4 =====
-- DROP VIew view_student_count_by_dept;
CREATE VIEW view_student_count_by_dept AS
	SELECT d.DeptName, COUNT(s.studentID) AS Total_Students 
    FROM Student s
    JOIN Department d ON d.DeptID = s.DeptID
    GROUP BY d.DeptName;
    
SELECT * FROM view_student_count_by_dept;
SELECT MAX(Total_Students) AS Most_Students 
FROM view_student_count_by_dept ;
    
-- CÂU 5 
DELIMITER // 
CREATE PROCEDURE Get_Top_Score_Student (
	IN varCourseID VARCHAR(6)
)
BEGIN

SELECT e.studentid, e.courseid, e.score FROM Enrollment e 
JOIN student s ON s.studentID = e.studentID
JOIN course c ON c.courseID = e.courseID
WHERE c.courseID = varCourseID


END //

DELIMITER ;
    
    


    
    
    
    
    
    
    
    
    
    
    
    
    