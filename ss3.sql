create database ss03;
use ss03;

-- bai kha 1
CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    email VARCHAR(100) UNIQUE
);

INSERT INTO Student (student_id, full_name, date_of_birth, email)
VALUES
(1, 'Nguyễn Văn An', '2002-05-10', 'an.nguyen@example.com'),
(2, 'Trần Thị Bình', '2001-11-22', 'binh.tran@example.com'),
(3, 'Lê Hoàng Cường', '2003-03-15', 'cuong.le@example.com');

SELECT * FROM Student;
SELECT student_id, full_name FROM Student;

-- bai kha 2

INSERT INTO Student (student_id, full_name, date_of_birth, email)
VALUES
(4, 'Phạm Thị Dung', '2002-08-20', 'dung.pham@example.com'),
(5, 'Hoàng Văn Em', '2001-12-02', 'em.hoang@example.com');

UPDATE Student SET email = 'cuong.le_new@example.com' WHERE student_id = 3;

UPDATE Student SET date_of_birth = '2002-01-05' WHERE student_id = 2;

DELETE FROM Student WHERE student_id = 5;

SELECT * FROM Student;

-- bai gioi 1

CREATE TABLE Subject (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL,
    credit INT CHECK (credit > 0)
);

INSERT INTO Subject (subject_id, subject_name, credit)
VALUES
(1, 'Cơ sở dữ liệu', 3),
(2, 'Lập trình Java', 4),
(3, 'Mạng máy tính', 3);

UPDATE Subject SET credit = 4 WHERE subject_id = 1;

UPDATE Subject SET subject_name = 'Lập trình Java nâng cao' WHERE subject_id = 2;

SELECT * FROM Subject;

-- bai gioi 2

CREATE TABLE Enrollment (
    student_id INT,
    subject_id INT,
    enroll_date DATE,
    
    PRIMARY KEY (student_id, subject_id),
    
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);

INSERT INTO Enrollment (student_id, subject_id, enroll_date)
VALUES
(1, 1, '2024-09-01'),
(1, 2, '2024-09-01'),
(2, 1, '2024-09-02');

SELECT * FROM Enrollment;

SELECT * FROM Enrollment WHERE student_id = 1;

-- bai xuat sac 1

CREATE TABLE Score (
    student_id INT,
    subject_id INT,
    mid_score DECIMAL(4,2) CHECK (mid_score BETWEEN 0 AND 10),
    final_score DECIMAL(4,2) CHECK (final_score BETWEEN 0 AND 10),

    PRIMARY KEY (student_id, subject_id),

    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);

INSERT INTO Score (student_id, subject_id, mid_score, final_score)
VALUES
(1, 1, 7.5, 8.0),
(1, 2, 6.5, 7.0),
(2, 1, 8.0, 9.0);

UPDATE Score SET final_score = 8.5 WHERE student_id = 1 AND subject_id = 2;

SELECT * FROM Score;

SELECT student_id, subject_id, final_score FROM Score WHERE final_score >= 8;
