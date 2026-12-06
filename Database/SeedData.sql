-- Sample rows for the Code First School database (run AFTER Update-Database has created the tables).
-- Works for both SchoolDBCodeFirstRazor and SchoolDBCodeFirstMVC: change the USE line.
SET NOCOUNT ON;
INSERT INTO Departments (DepartmentName, Budget, StartDate) VALUES
 (N'Software Engineering', 250000.00, '2018-09-01'),
 (N'Computer Science',     320000.00, '2015-09-01'),
 (N'Information Systems',  180000.00, '2019-09-01'),
 (N'Data Science',         210000.00, '2021-09-01'),
 (N'Mathematics',          150000.00, '2010-09-01');

INSERT INTO Instructors (LastName, FirstName, HireDate) VALUES
 (N'Pham',  N'Ky Trung',  '2012-08-15'),
 (N'Nguyen',N'Chi Thien', '2016-02-01'),
 (N'Tran',  N'Thi Mai',   '2019-09-10'),
 (N'Le',    N'Van Hung',  '2014-03-20'),
 (N'Vo',    N'Minh Anh',  '2020-01-06');

INSERT INTO Students (LastName, FirstName, EnrollmentDate) VALUES
 (N'Nguyen', N'Minh Anh',    '2023-09-05'),
 (N'Do',     N'Thao Vy',     '2023-09-05'),
 (N'Truong', N'Gia Bao',     '2023-09-05'),
 (N'Pham',   N'Quoc Bao',    '2024-09-02'),
 (N'Le',     N'Thu Ha',      '2024-09-02'),
 (N'Vo',     N'Gia Han',     '2022-09-05'),
 (N'Dang',   N'Quang Vinh',  '2022-09-05'),
 (N'Bui',    N'Hoai Nam',    '2025-09-01');

INSERT INTO Courses (Title, Credits, DepartmentID) VALUES
 (N'Introduction to Software Engineering', 3, 1),
 (N'Database Systems',                     4, 2),
 (N'Web Application Development',          3, 1),
 (N'Algorithms and Data Structures',       4, 2),
 (N'Systems Analysis and Design',          3, 3),
 (N'Machine Learning Fundamentals',        3, 4),
 (N'Discrete Mathematics',                 3, 5),
 (N'Software Testing',                     3, 1);

INSERT INTO Enrollments (CourseID, StudentID, Grade) VALUES
 (1,1,9.00),(2,1,8.50),(3,1,9.50),(8,1,9.00),
 (1,2,8.00),(5,2,8.75),(3,2,9.25),
 (1,3,8.50),(3,3,9.00),(2,3,7.75),
 (4,4,7.00),(7,4,6.50),
 (6,5,9.00),(2,5,8.25),
 (5,6,8.00),(4,7,7.50),(8,8,8.50);
