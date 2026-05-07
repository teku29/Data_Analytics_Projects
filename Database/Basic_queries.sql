USE student_analytics;

-- Query 1: Top 10 Performers
SELECT 
    Student_id, 
    Final_Score, 
    Attendance_rate,
    Study_Hours_Per_Week
FROM Students
ORDER BY Final_Score DESC
LIMIT 10;

-- Query 2: Pass/Fail Summary
SELECT 
    passed,
    COUNT(*) AS Student_Count,
    ROUND(AVG(Final_Score), 2) AS Avg_Score,
    ROUND(AVG(Attendance_Rate), 2) AS Avg_Attendance
FROM students
GROUP BY passed;

-- Query 3: Gender-wise Performance
SELECT 
    gender,
    COUNT(*) AS count,
    ROUND(AVG(Final_Score), 2) AS Avg_Score,
    ROUND(AVG(Study_Hours_Per_Week), 2) AS Avg_Study_Hours,
    ROUND(AVG(Attendance_Rate), 2) AS Avg_Attendance
FROM students
GROUP BY gender;

-- Query 4: Parent Education Impact
SELECT 
    Parent_Education,
    COUNT(*) AS Student_Count,
    ROUND(AVG(Final_Score), 2) AS Avg_Final_Score,
    COUNT(CASE WHEN passed = 'Yes' THEN 1 END) AS Passed_Count
FROM students
GROUP BY Parent_Education
ORDER BY Avg_Final_Score DESC;

-- Query 5: Internet Access Impact
SELECT 
    Internet_Access,
    COUNT(*) AS Student_Count,
    ROUND(AVG(Final_Score), 2) AS Avg_Score
FROM students
GROUP BY Internet_Access;

-- Query 6: Attendance & Performance Correlation
SELECT 
    CASE 
        WHEN Attendance_Rate >= 90 THEN '90-100%'
        WHEN Attendance_Rate >= 80 THEN '80-90%'
        WHEN Attendance_Rate >= 70 THEN '70-80%'
        ELSE 'Below 70%'
    END AS Attendance_Band,
    COUNT(*) AS Student_Count,
    ROUND(AVG(Final_Score), 2) AS Avg_Final_Score
FROM students
GROUP BY Attendance_Rate;