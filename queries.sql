USE univer;

WITH students_subjects AS (SELECT b.full_name    AS student_name,
                                   b.gpa as gpa,
                                   s.subject_name AS subject_name
                            FROM bachelor_students AS b
                                     JOIN student_group_link_ba AS l
                                          ON b.student_id = l.student_id
                                     JOIN subject_groups AS g
                                          ON l.group_id = g.group_id
                                     JOIN subjects AS s
                                          ON g.subject_id = s.subject_id

                            UNION ALL

                            SELECT m.full_name    AS student_name,
                                   m.gpa as gpa,
                                   s.subject_name AS subject_name
                            FROM master_students AS m
                                     JOIN student_group_link_ma AS l
                                          ON m.student_id = l.student_id
                                     JOIN subject_groups AS g
                                          ON l.group_id = g.group_id
                                     JOIN subjects AS s
                                          ON g.subject_id = s.subject_id
                            )
SELECT student_name, SUM(gpa)
FROM students_subjects
WHERE gpa < (SELECT AVG(gpa) FROM students_subjects)
GROUP BY student_name
HAVING student_name > 'L'
LIMIT 3;