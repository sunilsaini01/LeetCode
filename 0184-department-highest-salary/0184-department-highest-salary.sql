WITH max_salary AS (
    SELECT departmentId,
           MAX(salary) AS highest_salary
    FROM Employee
    GROUP BY departmentId
)
SELECT d.name AS Department,
       e.name AS Employee,
       e.salary AS Salary
FROM Employee e
JOIN max_salary m
    ON e.departmentId = m.departmentId
    AND e.salary = m.highest_salary
JOIN Department d
    ON e.departmentId = d.id;