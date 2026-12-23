SELECT 
    MAX(dept_max) - MIN(dept_max) AS spend_difference
FROM (
    SELECT 
        department, 
        MAX(metric_value) AS dept_max
    FROM employee_metrics
    WHERE department IN ('Engineering', 'Marketing')
    GROUP BY department
) AS department_peaks;
