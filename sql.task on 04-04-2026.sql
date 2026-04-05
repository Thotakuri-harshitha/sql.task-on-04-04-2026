create database students_db;
use students_db;
CREATE TABLE Students (
   student_id INT PRIMARY KEY,
   name VARCHAR(50),
   email VARCHAR(100),
   phone VARCHAR(15),
   city VARCHAR(50),
   gender VARCHAR(10),
   dob DATE,
   course_id INT,
   join_date DATE
);

CREATE TABLE Courses (
   course_id INT PRIMARY KEY,
   course_name VARCHAR(50),
   duration_months INT,
   fees INT,
   trainer_name VARCHAR(50),
   mode VARCHAR(20), -- Online / Offline
   start_date DATE
);
INSERT INTO Courses VALUES
(1,'Java',6,30000,'Ravi','Online','2024-01-10'),
(2,'Python',8,50000,'Kiran','Offline','2024-02-15'),
(3,'SQL',4,25000,'Ravi','Online','2024-03-01'),
(4,'Data Science',10,80000,'Kiran','Online','2024-01-20'),
(5,'Web Dev',2,20000,'Anil','Offline','2024-04-01');

INSERT INTO Students VALUES
(101,'Suresh','s@gmail.com','999','Hyderabad','Male','2000-01-01',1,'2023-12-20'),
(102,'Sneha','sn@gmail.com','888','Hyderabad','Female','2001-02-02',2,'2024-01-01'),
(103,'Rahul','r@gmail.com','777','Chennai','Male','2000-03-03',3,'2024-02-01'),
(104,'Sita','si@gmail.com','666','Hyderabad','Female','2002-04-04',4,'2023-12-25'),
(105,'Kiran','k@gmail.com','555','Delhi','Male','2001-05-05',NULL,'2024-01-10'),
(106,'Sam','sa@gmail.com','444','Hyderabad','Male','2000-06-06',2,'2024-01-05');

-- inner join questions 
-- Show student name, course name, and fees where course fees are between 30,000 and 80,000 and student city is Hyderabad.
select s.name, c.course_name, c.fees
from students s
inner join Courses c
on s.course_id = c.course_id
WHERE c.fees between 30000 and 80000 
AND s.city = 'Hyderabad';

-- Find students whose course mode is Online and whose names start with 'S'. 
select s.name , c.course_name
from students s
inner join courses c
on s.course_id = c.course_id
where c.mode = 'online'
AND s.name like 's%';

-- Display course name and total number of students enrolled, but only for courses having more than 2 students.
select c.course_name, count(s.student_id) as total_students
from students s
inner join courses c
on s.course_id = c.course_id
group by c.course_name
having count(s.student_id) > 2;

-- List students who joined before course start date and course duration is greater than 6 months.
select s.name , c.course_name
from students s
inner join courses c 
on s.course_id = c.course_id
where s.join_date < c.start_date
AND c.duration_months > 6;

-- Find students enrolled in courses handled by trainers 'Ravi' or 'Kiran' and fees greater than 40,000.
select s.name, course_name,c.trainer_name
from students s
inner join courses c
on s.course_id = c.course_id
where c.trainer_name in ('Ravi','Kiran')
and c.fees > 40000;


-- LEFT JOIN
-- Show all students and their course details where course fees are greater than 50,000 OR student has no course assigned.
select s.name, course_name,c.fees
from courses c
left join students s
on s.course_id = c.course_id
where c.fees >50000 or s.course_id IS NULL;

-- Find students who are not enrolled in any course OR enrolled in Offline courses.
select s.name, c.mode
from courses c
left join students s 
on s.course_id = c.course_id
where s.course_id IS NULL or c.mode = 'Offline';

-- Display course name and number of students, including courses with zero students, and show only courses with student count less than 3.
select c.course_name, COUNT(s.student_id) AS total_students
from courses c 
left join students s 
on s.course_id = c.course_id 
group by c.course_name
having COUNT(s.student_id) < 3;

-- Show students whose course start date is between '2024-01-01' and '2024-12-31' OR who have no course.
select s.name ,c.course_name
from courses c 
left join students s
on c.course_id = s.course_id
where (c.start_date between '2024-01-01' and '2024-12-31')
or s.course_id IS NULL;

-- List all students and display course name only if course fees are above average fees, otherwise show NULL.
select s.name,
case 
   when c.fees > (SELECT AVG(fees) FROM Courses)
   then c.course_name
   else null
END AS course_name
FROM Students s
LEFT JOIN Courses c
ON s.course_id = c.course_id;



 -- RIGHT JOIN 
 
--  Show all courses with student names where course fees are greater than 40,000.
select s.name , c.course_name
from students s
right join courses c
on c.course_id = s.course_id 
where c.fees > 40000;

-- Find courses that have no students OR duration is less than 3 months.
select c.course_name
from students s 
right join courses c
on s.course_id = c.course_id
where s.student_id is null 
or c.duration_months < 3 ;

-- Display course name and total students, and show only courses where total students are between 1 and 5.
select c.course_name , count(s.student_id) as total_students
from students s
right join courses c 
on s.course_id = c.course_id
group by c.course_name
having count(s.student_id ) between 1 and 5;

-- List all courses where trainer name contains 'a' and show student names if available.
select c.course_name , s.name
from students s 
right join courses c 
on s.course_id = c.course_id 
where c.trainer_name like '%a%';

-- Show all courses and students where student join date is after '2023-01-01', but still include courses with no students.
select c.course_name, s.name,s.join_date
from students s 
right join courses c 
on s.course_id = c.course_id
where s.join_date > '2023-01-01'
or s.student_id IS NULL;

















 