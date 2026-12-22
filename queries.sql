SET NAMES utf8mb4;

-- Q1: Bütün tələbələri ada görə sıralayın (A -> Z).
SELECT student_id, student_code, student_name, student_email
FROM students
ORDER BY student_name ASC;

-- Q2: Krediti 4 və daha çox olan bütün kursları göstərin.
SELECT course_id, course_code, course_title, credits
FROM courses
WHERE credits >= 4
ORDER BY credits DESC, course_code ASC;

-- Q3: Adı verilmiş hərflə başlayan tələbələri tapın (LIKE istifadə edin).
SELECT student_id, student_code, student_name, student_email
FROM students
WHERE student_name LIKE 'A%'
ORDER BY student_name ASC;

-- Q4: Hər qeydiyyatı tələbənin adı, kursun adı, semestr və qiymətlə birlikdə göstərin (JOIN).
SELECT s.student_name, c.course_title, e.semester, e.grade
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id
ORDER BY e.semester, s.student_name, c.course_title;

-- Q5: Hər kursu müəllimin adı və fakültənin adı ilə birlikdə göstərin.
SELECT c.course_code, c.course_title, i.instructor_name, d.dept_name
FROM courses c
JOIN instructors i ON c.instructor_id = i.instructor_id
JOIN departments d ON c.dept_id = d.dept_id
ORDER BY c.course_code;

-- Q6: Hər kursdakı tələbələrin sayını göstərin, 0 tələbəsi olan kurslar da daxil olmaqla (LEFT JOIN + GROUP BY).
SELECT c.course_code, c.course_title, COUNT(e.enrollment_id) AS student_count
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_code, c.course_title
ORDER BY student_count ASC, c.course_code;

-- Q7: Hər kursun orta qiymətini göstərin, yalnız ən azı 3 tələbəsi olan kurslar üçün (HAVING).
SELECT c.course_code, c.course_title, ROUND(AVG(e.grade), 2) AS avg_grade, COUNT(*) AS total_enrollments
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_code, c.course_title
HAVING COUNT(*) >= 3
ORDER BY avg_grade DESC;

-- Q8: Payız 2026 semestrində 3-dən çox kurs götürən tələbələri tapın.
SELECT s.student_code, s.student_name, COUNT(*) AS course_count
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.student_code, s.student_name
HAVING COUNT(*) > 3
ORDER BY course_count DESC;

-- Q9: Orta qiyməti bütün tələbələrin orta qiymətindən yüksək olan tələbələri tapın (alt sorğu).
SELECT s.student_code, s.student_name, ROUND(AVG(e.grade), 2) AS student_avg
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id, s.student_code, s.student_name
HAVING AVG(e.grade) > (
    SELECT AVG(grade)
    FROM enrollments
    WHERE grade IS NOT NULL
)
ORDER BY student_avg DESC;

-- Q10: Hər tələbənin Payız 2026 semestrində götürdüyü ümumi krediti çoxdan aza doğru göstərin.
SELECT s.student_code, s.student_name, COALESCE(SUM(c.credits), 0) AS total_credits
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id AND e.semester = 'Payız 2026'
LEFT JOIN courses c ON e.course_id = c.course_id
GROUP BY s.student_id, s.student_code, s.student_name
ORDER BY total_credits DESC, s.student_name ASC;

-- Q11: UPDATE: qiymət səhv daxil edilib — bir tələbənin bir kursdakı qiymətini dəyişin.
UPDATE enrollments
SET grade = 96.00
WHERE student_id = 1 AND course_id = 1 AND semester = 'Payız 2026';

-- Q12: DELETE: tələbə kursdan çıxır — həmin bir qeydiyyatı silin.
DELETE FROM enrollments
WHERE student_id = 1 AND course_id = 1 AND semester = 'Payız 2026';
