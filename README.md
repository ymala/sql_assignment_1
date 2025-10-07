### Database univer schema:
- **bachelor_students** – stores bachelor students with student_id (primary key, auto-increment), full_name, course, funding_source (budget, contract, grant), and gpa.
- **master_students** – stores the same for master students. 
- **subjects** – stores subjects with subject_id (primary key, auto-increment), subject_name, ects_credits, and location (online or offline).
- **subject_groups** – stores groups for subjects with group_id (primary key) and subject_id. 
- **student_group_link_ba** – links bachelor students to groups via student_id and group_id.
- **student_group_link_ma** – links the same for master students.
