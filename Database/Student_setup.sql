-- Create Database
CREATE DATABASE IF NOT EXISTS Student_analytics;
USE Student_analytics;

-- Create Students Table
CREATE TABLE Students (
    Student_id VARCHAR(50) PRIMARY KEY,
    Gender VARCHAR(20),
    Age INT,
    Study_Hours_Per_Week DECIMAL(5,2),
    Attendance_rate DECIMAL(5,2),
    Parent_Education VARCHAR(50),
    Internet_access VARCHAR(20),
    Extracurricular VARCHAR(20),
    Previous_Score INT,
    Final_Score INT,
    Passed VARCHAR(20)
);

-- Create View for Analytics
CREATE VIEW Student_analytics_view AS
SELECT 
    Student_id,
    Gender,
    Age,
    Study_Hours_Per_Week,
    Attendance_rate,
    Parent_Education,
    Internet_access,
    Extracurricular,
    Previous_Score,
    Final_Score,
    Passed,
    ROUND((final_score - previous_score), 2) AS Score_improvement,
    CASE 
        WHEN final_score >= 80 THEN 'Excellent'
        WHEN final_score >= 70 THEN 'Good'
        WHEN final_score >= 60 THEN 'Average'
        ELSE 'Below Average'
    END AS Performance_Grade
FROM Students;