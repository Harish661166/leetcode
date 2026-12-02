SELECT
    Department,
    Employee,
    Salary
FROm (
    SELECT
        e.name Employee,
        d.name Department,
        e.salary Salary, 
        RANK() OVER (PARTITION BY e.departmentId ORDER BY e.salary DESC) as rank_no
    FROM Employee e
    LEFT JOIN Department d
    ON e.departmentId = d.id
)t
WHERE t.rank_no = 1