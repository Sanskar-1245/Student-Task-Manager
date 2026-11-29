create database student_task_manager;

use student_task_manager;

create table students 
(student_id int primary key auto_increment,
first_name varchar(100),
last_name varchar(100),
gender varchar(20),
mobile_number varchar(50),
email varchar(50),
course_name varchar(100),
admission_date date
);
insert into students(
first_name,
last_name,
gender,
mobile_number,
email,
course_name,
admission_date)
values
(
"kartik",
"harer",
"Male",
"1234567890",
"harer@mail.com",
"python",
curdate()
);
insert into students(
first_name,
last_name,
gender,
mobile_number,
email,
course_name,
admission_date)
values
(
"vignesh",
"chandrekar",
"Male",
"1234567123",
"vignesh@mail.com",
"python",
curdate()
);
insert into students(
first_name,
last_name,
gender,
mobile_number,
email,
course_name,
admission_date)
values
(
"anita",
"patil",
"female",
"4444567890",
"patil@mail.com",
"python",
curdate()
);
insert into students(
first_name,
last_name,
gender,
mobile_number,
email,
course_name,
admission_date)
values
(
"Siddhi",
"modekar",
"female",
"1111111111",
"sid@mail.com",
"Biology",
curdate()
),(
"Sanskar",
"parit",
"Male",
"2222222222",
"parit@mail.com",
"Mysql",
curdate()

);

update students set first_name = "Vighnesh" where student_id ="2";


CREATE TABLE attendance (
attendance_id INT PRIMARY KEY AUTO_INCREMENT,
student_id INT,
attendance_date DATE,
attendance_status VARCHAR(20),
remark TEXT,
FOREIGN KEY (student_id)
REFERENCES students(student_id)
);



CREATE TABLE tasks(
task_id int auto_increment primary key,
task_name varchar(100) not null,
due_date  date,
maximum_marks int not null default 100,
task_description text 
);

CREATE TABLE student_tasks
(
	student_task_id INT PRIMARY KEY AUTO_INCREMENT,
	student_id INT,
	task_id INT,
	marks_obtained INT,
    submission_date DATE,
	submission_status VARCHAR(50),
	remarks text,
	FOREIGN KEY (student_id)
    REFERENCES students(student_id),
    FOREIGN KEY (task_id)
    REFERENCES tasks(task_id)
);

CREATE TABLE student_tasks(student_task_id INT PRIMARY KEY AUTO_INCREMENT,student_id INT,task_id INT,marks_obtained INT,submission_date DATE,submission_status VARCHAR(50),remarks text,FOREIGN KEY (student_id)REFERENCES students(student_id),FOREIGN KEY (task_id)REFERENCES tasks(task_id));

create table users(
user_id int primary key auto_increment,
user_name varchar(100),
password varchar(100),
full_name varchar(200)
);

insert into users
(
user_name,
password,
full_name)
values
("sanskar",
"mysql123",
"sanskar parit"
)