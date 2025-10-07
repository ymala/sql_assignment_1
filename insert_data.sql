USE univer;


INSERT INTO subjects (subject_id, subject_name, ects_credits, location) VALUES
    (1, 'Discrete Mathematics', 6, 'offline'),
    (2, 'Object-Oriented Programming', 5, 'offline'),
    (3, 'Advanced Data Structures', 7, 'online'),
    (4, 'Linear Algebra', 6, 'offline'),
    (5, 'Database Systems Design', 5, 'online');


INSERT INTO subject_groups (group_id, subject_id) VALUES
    ('BA11', 1),
    ('BA21', 2),
    ('BA31', 2),
    ('BA41', 3),
    ('BA51', 4),
    ('MA11', 5),
    ('MA21', 5);


INSERT INTO bachelor_students (full_name, course, funding_source, gpa) VALUES
    ('Ivanenko Oleksandr', 1, 'budget', NULL),
    ('Kovalenko Iryna', 1, 'contract', NULL),
    ('Petrenko Viktor', 2, 'budget', 88),
    ('Melnyk Daryna', 2, 'grant', 91),
    ('Shevchenko Mykola', 2, 'contract', 67),
    ('Boyko Tetyana', 3, 'budget', 90),
    ('Tkachenko Andriy', 3, 'grant', 86),
    ('Kovalchuk Mariya', 3, 'contract', 64),
    ('Kravchenko Bohdan', 4, 'budget', 73),
    ('Polishchuk Olena', 4, 'contract', 98),
    ('Lysenko Roman', 1, 'budget', NULL),
    ('Morozenko Svitlana', 2, 'contract', 81),
    ('Vovk Oleh', 3, 'budget', 75),
    ('Savchenko Anna', 4, 'grant', 84),
    ('Tkachuk Maksym', 1, 'contract', NULL),
    ('Kuzmenko Yana', 2, 'budget', 86),
    ('Honcharuk Serhiy', 3, 'contract', 77),
    ('Davydenko Lesia', 4, 'budget', 79),
    ('Zayets Kyrylo', 1, 'grant', NULL),
    ('Fedorovych Vitaliy', 2, 'contract', 82);

INSERT INTO master_students (full_name, course, funding_source, gpa) VALUES
    ('Hrytsenko Sofiya', 1, 'budget', NULL),
    ('Prokopenko Petro', 1, 'contract', 88),
    ('Oliynyk Yuliya', 2, 'grant', 89),
    ('Levchenko Artem', 2, 'budget', 79),
    ('Tkach Ihor', 1, 'contract', NULL),
    ('Kostenko Diana', 1, 'budget', 81),
    ('Bondarenko Yuriy', 2, 'contract', 70),
    ('Martynenko Olena', 2, 'grant', 74),
    ('Sydorenko Vasyl', 1, 'contract', NULL),
    ('Romanenko Alina', 2, 'budget', 91);

TRUNCATE TABLE student_group_link_ba;

INSERT INTO student_group_link_ba (student_id, group_id) VALUES
(1, 'BA11'), (1, 'BA41'), (1, 'BA31'),
(2, 'BA11'), (2, 'BA31'), (2, 'BA41'),
(3, 'BA11'), (3, 'BA41'), (3, 'BA31'),
(4, 'BA11'), (4, 'BA41'), (4, 'BA31'),
(5, 'BA11'), (5, 'BA31'), (5, 'BA41'),
(6, 'BA21'), (6, 'BA41'),
(7, 'BA31'), (7, 'BA41'),
(8, 'BA11'), (8, 'BA31'),
(9, 'BA41'), (9, 'BA21'),
(10, 'BA41'), (10, 'BA31'),
(11, 'BA11'), (11, 'BA31'),
(12, 'BA21'), (12, 'BA41'),
(13, 'BA31'),
(14, 'BA41'),
(15, 'BA11'),
(16, 'BA21'),
(17, 'BA31'),
(18, 'BA41'),
(19, 'BA11'),
(20, 'BA21');

INSERT INTO student_group_link_ma (student_id, group_id) VALUES
(1, 'MA11'),
(2, 'MA11'),
(5, 'MA11'),
(6, 'MA11'),
(9, 'MA11'),
(3, 'MA21'),
(4, 'MA21'),
(7, 'MA21'),
(8, 'MA21'),
(10, 'MA21');