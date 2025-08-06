# 🎓 University Enrollment System – SQL Project

## 📌 Blueprint 2: The Intermediate Challenge

This project simulates a **University Enrollment System** designed to deepen your SQL expertise through **real-world database design** and **data analysis challenges**.

It focuses on mastering:
- Many-to-many relationships
- Conditional logic via CASE
- Subqueries and JOINs
- Date & Time functions
- Aggregation and filtering

---

## 🧱 Schema Design

The database consists of four core tables:

### 🧑‍🎓 Students
| Column       | Type    | Description              |
|--------------|---------|--------------------------|
| student_id   | INT     | Primary Key              |
| first_name   | TEXT    |                          |
| last_name    | TEXT    |                          |
| major        | TEXT    | Student's field of study |

### 👨‍🏫 Professors
| Column         | Type    | Description       |
|----------------|---------|-------------------|
| professor_id   | INT     | Primary Key       |
| first_name     | TEXT    |                   |
| last_name      | TEXT    |                   |
| department     | TEXT    | Department name   |

### 📚 Courses
| Column       | Type    | Description                     |
|--------------|---------|---------------------------------|
| course_id    | INT     | Primary Key                     |
| course_name  | TEXT    | Name of the course              |
| credits      | INT     | Credit hours                    |
| professor_id | INT     | Foreign Key → Professors        |

### 📝 Enrollments (Junction Table)
| Column         | Type    | Description                      |
|----------------|---------|----------------------------------|
| enrollment_id  | INT     | Primary Key                      |
| student_id     | INT     | Foreign Key → Students           |
| course_id      | INT     | Foreign Key → Courses            |
| enrollment_date| DATE    | When the student enrolled        |
| grade          | CHAR(1) | Grade received (A, B, C, etc.)   |

---

## ❓ Business Questions Answered

### 1️⃣ List all students enrolled in the 'Database Systems' course.
- **Goal**: Filter students based on a specific course name.
- **Concepts**: JOINs, filtering

---

### 2️⃣ Find the professor who teaches the most students.
- **Goal**: Identify the professor with the highest student reach.
- **Concepts**: Multiple JOINs, COUNT, GROUP BY, ORDER BY, LIMIT

---

### 3️⃣ Calculate GPA for a specific student.
- **Goal**: Map grades (A, B, C, ...) to grade points (4, 3, 2...) using CASE.
- **Concepts**: `CASE`, aggregation, filtering

---

### 4️⃣ Find all courses that have no students enrolled.
- **Goal**: Identify courses with zero enrollments.
- **Concepts**: `LEFT JOIN` or `NOT EXISTS`

---

### 5️⃣ List the top 3 majors with the highest number of student enrollments.
- **Goal**: Rank majors based on total course enrollments.
- **Concepts**: JOINs, COUNT, GROUP BY, ORDER BY, LIMIT

---

## 🛠️ Sample Technologies Used

- **Database**: PostgreSQL / MySQL / SQLite (your choice)
- **Tools**: DB Browser for SQLite, pgAdmin, MySQL Workbench, DBeaver
- **Language**: SQL

---

## 🔍 Key SQL Concepts Practiced

- Table creation with primary/foreign keys
- Modeling many-to-many relationships
- Conditional logic using `CASE`
- JOINs: `INNER`, `LEFT`
- Aggregate functions: `COUNT()`, `AVG()`
- Filtering with `WHERE`, `HAVING`
- Date filtering with `DATE` functions
- Ranking with `ORDER BY` and `LIMIT`

---

## 📈 Sample Output Snapshots (Optional)

> Include screenshots of query results or visualizations here if using tools like Power BI or Excel.

---

## 🧠 Learning Outcome

By completing this project, you’ll gain real-world experience with normalized database design and querying logic, crucial for roles like:

- **Data Analyst**
- **Business Intelligence Analyst**
- **SQL Developer**
- **Backend Developer**
- **Data Engineer (entry-level)**

---

## 🧳 Bonus Ideas

- Add triggers for grade updates.
- Use stored procedures for GPA calculation.
- Visualize major-wise enrollments over time.
- Add attendance tracking and semester filters.

---

## 🏁 Conclusion

This project reflects a practical understanding of academic data modeling, helping you stand out in interviews, coding assessments, or internships by showcasing your ability to work with realistic relational databases.
