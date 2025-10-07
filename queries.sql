USE univer;


SELECT
    b.full_name    AS student_name,
    s.subject_name AS subject_name
FROM bachelor_students AS b
         JOIN student_group_link_ba AS l
              ON b.student_id = l.student_id
         JOIN subject_groups AS g
              ON l.group_id = g.group_id
         JOIN subjects AS s
              ON g.subject_id = s.subject_id

UNION ALL

SELECT
    m.full_name    AS student_name,
    s.subject_name AS subject_name
FROM master_students AS m
         JOIN student_group_link_ma AS l
              ON m.student_id = l.student_id
         JOIN subject_groups AS g
              ON l.group_id = g.group_id
         JOIN subjects AS s
              ON g.subject_id = s.subject_id;


WITH grant_avg AS (
    SELECT AVG(gpa) AS avg_gpa
    FROM bachelor_students
    WHERE funding_source = 'grant'
)
SELECT full_name, gpa
FROM bachelor_students, grant_avg
WHERE funding_source != 'grant'
  AND gpa >= grant_avg.avg_gpa;


SELECT full_name, gpa
FROM bachelor_students
WHERE gpa < (SELECT AVG(gpa) FROM bachelor_students);


SELECT sg.group_id,
       AVG(bs.gpa) AS avg_gpa,
       COUNT(bs.student_id) AS students_count
FROM student_group_link_ba AS sg
         JOIN bachelor_students AS bs ON sg.student_id = bs.student_id
GROUP BY sg.group_id
HAVING COUNT(bs.student_id) > 5;


SELECT full_name, subject_name
FROM bachelor_students
         CROSS JOIN subjects
LIMIT 30;


SELECT * FROM bachelor_students
ORDER BY course;