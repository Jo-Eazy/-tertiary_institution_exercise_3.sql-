/* I had to start from over after installing XAMPP.
For some reason, it dropped all my schemas before the installation.
and I have no idea how to get it back, but I can still do work, so I'm not too bothered
However, some of the code I did is different, but it is still relevant to the exercise.
*/
CREATE DATABASE `exercise_3` ;

CREATE TABLE `exercise_3`.`students` (
  `student_id` INT,
  `name` VARCHAR(100),
  `major` VARCHAR(100),
  `year_of_year` INT,
  PRIMARY KEY (`student_id`));

INSERT INTO `exercise_3`.`students` (`student_id`, `name`, `major`, `year_of_year`) 
VALUES ('1', 'Alice Johnson', 'Computer Science', '2');
INSERT INTO `exercise_3`.`students` (`student_id`, `name`, `major`, `year_of_year`) 
VALUES ('2', 'Bob Smith', 'Mechanical Engineering', '3');
INSERT INTO `exercise_3`.`students` (`student_id`, `name`, `major`, `year_of_year`) 
VALUES ('3', 'Charlie Brown', 'Business Administration', '1');

-- I spelled wrongly
ALTER TABLE `exercise_3`.`students` 
CHANGE COLUMN `year_of_year` `year_of_study` INT(11) NULL DEFAULT NULL ;

CREATE TABLE `exercise_3`.`courses` (
  `course_id` INT,
  `course_name` VARCHAR(100),
  `department` VARCHAR(100),
  `credits` INT,
  PRIMARY KEY (`course_id`));

INSERT INTO `exercise_3`.`courses` (`course_id`, `course_name`, `department`, `credits`) 
VALUES ('101', 'Introduction to Programming', 'Computer Science', '3');
INSERT INTO `exercise_3`.`courses` (`course_id`, `course_name`, `department`, `credits`) 
VALUES ('102', 'Thermodynamics', 'Mechanical Engineering', '4');
INSERT INTO `exercise_3`.`courses` (`course_id`, `course_name`, `department`, `credits`) 
VALUES ('103', 'Marketing 101', 'Business Administration', '3');

CREATE TABLE `exercise_3`.`enrollments` (
  `enrollment_id` INT,
  `student_id` INT,
  `course_id` INT,
  `enrollment_date` DATE,
  PRIMARY KEY (`enrollment_id`));

-- Adding a Foreign Key for student_id
-- I was given this through CHATGPT as "Optional (Best Practice)" to add CASCADE rules
ALTER TABLE `exercise_3`.`enrollments`
ADD CONSTRAINT fk_enrollments_students
FOREIGN KEY (`student_id`)
REFERENCES `exercise_3`.`students`(`student_id`)
ON DELETE CASCADE
ON UPDATE CASCADE;

-- Adding Foreign Key for course_id
ALTER TABLE `exercise_3`.`enrollments`
ADD CONSTRAINT fk_enrollments_courses
FOREIGN KEY (`course_id`)
REFERENCES `exercise_3`.`courses`(`course_id`)
ON DELETE CASCADE
ON UPDATE CASCADE;

INSERT INTO `exercise_3`.`enrollments` (`enrollment_id`, `student_id`, `course_id`, `enrollment_date`) 
VALUES ('1', '1', '101', '2023-09-01');
INSERT INTO `exercise_3`.`enrollments` (`enrollment_id`, `student_id`, `course_id`, `enrollment_date`) 
VALUES ('2', '2', '102', '2023-09-01');
INSERT INTO `exercise_3`.`enrollments` (`enrollment_id`, `student_id`, `course_id`, `enrollment_date`) 
VALUES ('3', '3', '103', '2023-09-01');
INSERT INTO `exercise_3`.`enrollments` (`enrollment_id`, `student_id`, `course_id`, `enrollment_date`) 
VALUES ('4', '1', '103', '2023-09-02');

SELECT 
	`exercise_3`.`students`.`name` AS student_name,
    `exercise_3`.`courses`.`course_name`,
    `exercise_3`.`enrollments`.`enrollment_date`
FROM `exercise_3`.`students`
-- INNER JOIN returns only students who are enrolled and excludes students with no enrollments
-- (For INNER JOIN, enrollment must exist)
INNER JOIN `exercise_3`.`enrollments`
	ON `exercise_3`.`students`.`student_id` = `exercise_3`.`enrollments`.`student_id`
-- LEFT JOIN returns all enrollments, even if a course record is missing.
-- This prevents loss of enrollment records
LEFT JOIN `exercise_3`.`courses`
	ON `exercise_3`.`enrollments`.`course_id` = `exercise_3`.`courses`.`course_id`
-- ORDER BY shows most recent enrollments first
ORDER BY `exercise_3`.`enrollments`.`enrollment_date` DESC;
