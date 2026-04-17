

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    status VARCHAR(20),

    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO enrollments VALUES
(1,1,1,'2023-09-10','Active'),
(2,2,2,'2023-09-11','Active'),
(3,3,3,'2023-09-12','Completed'),
(4,4,1,'2023-09-13','Active'),
(5,5,4,'2023-09-14','Active');

SELECT 
students.first_name,
students.last_name,
courses.course_name,
enrollments.status
FROM enrollments
JOIN students 
ON enrollments.student_id = students.student_id
JOIN courses 
ON enrollments.course_id = courses.course_id;
