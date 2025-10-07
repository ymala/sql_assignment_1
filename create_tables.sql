CREATE DATABASE IF NOT EXISTS univer;

USE univer;

CREATE TABLE bachelor_students (student_id INT PRIMARY KEY AUTO_INCREMENT,
                                full_name VARCHAR(100) NOT NULL,
                                course INT NOT NULL,
                                funding_source ENUM('budget', 'contract', 'grant') NOT NULL,
                                gpa DECIMAL(5, 2)
);


CREATE TABLE master_students (student_id INT PRIMARY KEY AUTO_INCREMENT,
                              full_name VARCHAR(100) NOT NULL,
                              course INT NOT NULL,
                              funding_source ENUM('budget', 'contract', 'grant') NOT NULL,
                              gpa DECIMAL(5, 2)
);


CREATE TABLE subjects (subject_id INT PRIMARY KEY AUTO_INCREMENT,
                       subject_name VARCHAR(100) NOT NULL,
                       ects_credits INT NOT NULL CHECK (ects_credits > 0),
                       location ENUM('online', 'offline') NOT NULL
);


CREATE TABLE subject_groups (group_id VARCHAR(5) PRIMARY KEY,
                             subject_id INT NOT NULL
);


CREATE TABLE student_group_link_ba (student_id INT NOT NULL,
                                    group_id VARCHAR(5) NOT NULL
);

CREATE TABLE student_group_link_ma (student_id INT NOT NULL,
                                    group_id VARCHAR(5) NOT NULL
);





