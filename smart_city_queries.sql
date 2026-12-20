-- =====================================================================
-- Smart City Management System - SQL Queries (PostgreSQL / Supabase)
-- CMPE343 Term Project
-- Run smart_city_ddl.sql and smart_city_dml.sql first.
-- Run each query separately (one screenshot per query).
-- =====================================================================


-- Q1. Number of service requests per department (JOIN, GROUP BY, ORDER BY)
SELECT d.dept_name,
       COUNT(sr.request_id) AS total_requests
FROM departments d
LEFT JOIN service_requests sr ON sr.department_id = d.department_id
GROUP BY d.dept_name
ORDER BY total_requests DESC;


-- Q2. Total unpaid bills per citizen (JOIN, SUM, HAVING)
SELECT c.full_name,
       SUM(b.amount) AS total_unpaid
FROM citizens c
JOIN utility_bills b ON b.citizen_id = c.citizen_id
WHERE b.is_paid = false
GROUP BY c.citizen_id, c.full_name
HAVING SUM(b.amount) > 0
ORDER BY total_unpaid DESC;


-- Q3. Unpaid amount, count and average per utility type (SUM, COUNT, AVG, ROUND)
SELECT utility_type,
       COUNT(*)                AS unpaid_bills,
       SUM(amount)             AS total_unpaid,
       ROUND(AVG(amount), 2)   AS avg_unpaid
FROM utility_bills
WHERE is_paid = false
GROUP BY utility_type
ORDER BY total_unpaid DESC;


-- Q4. Citizens per zone and population density (JOIN, numeric functions)
SELECT z.zone_name,
       COUNT(c.citizen_id)                     AS registered_citizens,
       z.population,
       ROUND(z.population / z.area_km2, 2)     AS density_per_km2
FROM zones z
LEFT JOIN citizens c ON c.zone_id = z.zone_id
GROUP BY z.zone_id, z.zone_name, z.population, z.area_km2
ORDER BY density_per_km2 DESC;


-- Q5. Salary statistics per department (JOIN, AVG, MIN, MAX)
SELECT d.dept_name,
       COUNT(e.employee_id)       AS employees,
       ROUND(AVG(e.salary), 2)    AS avg_salary,
       MIN(e.salary)              AS min_salary,
       MAX(e.salary)              AS max_salary
FROM departments d
JOIN employees e ON e.department_id = d.department_id
GROUP BY d.dept_name
ORDER BY avg_salary DESC;


-- Q6. Employees earning more than their department average (correlated subquery)
SELECT e.full_name,
       d.dept_name,
       e.salary
FROM employees e
JOIN departments d ON d.department_id = e.department_id
WHERE e.salary > (SELECT AVG(e2.salary)
                  FROM employees e2
                  WHERE e2.department_id = e.department_id)
ORDER BY e.salary DESC;


-- Q7. Overdue unpaid bills with number of days overdue (date functions)
SELECT c.full_name,
       b.utility_type,
       b.amount,
       b.due_date,
       CURRENT_DATE - b.due_date AS days_overdue
FROM utility_bills b
JOIN citizens c ON c.citizen_id = b.citizen_id
WHERE b.is_paid = false
  AND b.due_date < CURRENT_DATE
ORDER BY days_overdue DESC;


-- Q8. Citizens grouped by email provider (string functions SPLIT_PART)
SELECT SPLIT_PART(email, '@', 2) AS email_domain,
       COUNT(*)                  AS citizens
FROM citizens
GROUP BY email_domain
ORDER BY citizens DESC;


-- Q9. Citizens whose name starts with 'A' (string functions, ILIKE)
SELECT full_name,
       UPPER(full_name)                    AS name_upper,
       LENGTH(full_name)                   AS name_length,
       INITCAP(SPLIT_PART(email, '@', 1))  AS username
FROM citizens
WHERE full_name ILIKE 'a%'
ORDER BY full_name;


-- Q10. Citizens by age group (date functions, CASE, GROUP BY)
SELECT CASE
         WHEN DATE_PART('year', AGE(birth_date)) < 18 THEN 'Under 18'
         WHEN DATE_PART('year', AGE(birth_date)) BETWEEN 18 AND 35 THEN '18-35'
         WHEN DATE_PART('year', AGE(birth_date)) BETWEEN 36 AND 60 THEN '36-60'
         ELSE 'Over 60'
       END AS age_group,
       COUNT(*) AS citizens
FROM citizens
WHERE birth_date IS NOT NULL
GROUP BY age_group
ORDER BY citizens DESC;


-- Q11. Open requests older than 30 days (date arithmetic, JOIN)
SELECT sr.request_id,
       c.full_name AS citizen,
       d.dept_name,
       sr.created_at,
       CURRENT_DATE - sr.created_at::date AS days_open
FROM service_requests sr
JOIN citizens c    ON c.citizen_id = sr.citizen_id
JOIN departments d ON d.department_id = sr.department_id
WHERE sr.status = 'Open'
  AND sr.created_at < NOW() - INTERVAL '30 days'
ORDER BY days_open DESC;


-- Q12. Sensors and readings per zone (multi-table JOIN, COUNT)
SELECT z.zone_name,
       COUNT(DISTINCT s.sensor_id)  AS sensors,
       COUNT(r.reading_id)          AS total_readings
FROM zones z
LEFT JOIN sensors s          ON s.zone_id = z.zone_id
LEFT JOIN sensor_readings r  ON r.sensor_id = s.sensor_id
GROUP BY z.zone_id, z.zone_name
ORDER BY total_readings DESC;


-- Q13. Zones that have at least one non-active sensor (EXISTS subquery)
SELECT z.zone_name,
       z.population,
       (SELECT COUNT(*)
        FROM sensors s2
        WHERE s2.zone_id = z.zone_id
          AND s2.status <> 'Active') AS non_active_sensors
FROM zones z
WHERE EXISTS (SELECT 1
              FROM sensors s
              WHERE s.zone_id = z.zone_id
                AND s.status <> 'Active')
ORDER BY non_active_sensors DESC, z.zone_name;


-- Q14. Hiring trend per year (EXTRACT, COUNT, AVG)
SELECT EXTRACT(YEAR FROM hire_date)  AS hire_year,
       COUNT(*)                      AS hired,
       ROUND(AVG(salary), 2)         AS avg_salary
FROM employees
GROUP BY hire_year
ORDER BY hire_year;


-- Q15. Zones ranked by unpaid bills (window function RANK)
SELECT z.zone_name,
       COALESCE(SUM(b.amount), 0) AS unpaid_total,
       RANK() OVER (ORDER BY COALESCE(SUM(b.amount), 0) DESC) AS unpaid_rank
FROM zones z
LEFT JOIN citizens c       ON c.zone_id = z.zone_id
LEFT JOIN utility_bills b  ON b.citizen_id = c.citizen_id
                          AND b.is_paid = false
GROUP BY z.zone_id, z.zone_name
ORDER BY unpaid_rank;


-- Q16. Citizens with more requests than the average (CTE + subquery)
WITH req_count AS (
    SELECT citizen_id, COUNT(*) AS n
    FROM service_requests
    GROUP BY citizen_id
)
SELECT c.full_name,
       z.zone_name,
       rc.n AS requests
FROM req_count rc
JOIN citizens c ON c.citizen_id = rc.citizen_id
JOIN zones z    ON z.zone_id = c.zone_id
WHERE rc.n > (SELECT AVG(n) FROM req_count)
ORDER BY rc.n DESC;


-- Q17. Latest reading of each sensor (DISTINCT ON)  [assumes reading_value, recorded_at]
SELECT DISTINCT ON (s.sensor_id)
       s.sensor_id,
       s.sensor_type,
       z.zone_name,
       r.reading_value,
       r.recorded_at
FROM sensors s
JOIN zones z            ON z.zone_id = s.zone_id
JOIN sensor_readings r  ON r.sensor_id = s.sensor_id
ORDER BY s.sensor_id, r.recorded_at DESC;


-- Q18. Average reading per sensor type and zone (JOIN, AVG)  [assumes reading_value]
SELECT z.zone_name,
       s.sensor_type,
       COUNT(r.reading_id)             AS readings,
       ROUND(AVG(r.reading_value), 2)  AS avg_value,
       MAX(r.reading_value)            AS max_value
FROM sensor_readings r
JOIN sensors s ON s.sensor_id = r.sensor_id
JOIN zones z   ON z.zone_id = s.zone_id
GROUP BY z.zone_name, s.sensor_type
ORDER BY z.zone_name, avg_value DESC;


-- Q19. Budget per employee for each department (NULLIF, numeric functions)
SELECT d.dept_name,
       d.budget,
       COUNT(e.employee_id) AS employees,
       ROUND(d.budget / NULLIF(COUNT(e.employee_id), 0), 2) AS budget_per_employee
FROM departments d
LEFT JOIN employees e ON e.department_id = d.department_id
GROUP BY d.department_id, d.dept_name, d.budget
ORDER BY budget_per_employee DESC NULLS LAST;


-- Q20. Request status distribution with percentage (window function, ROUND)
SELECT status,
       COUNT(*) AS requests,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS percentage
FROM service_requests
GROUP BY status
ORDER BY requests DESC;


-- Q21. Monthly requests trend (TO_CHAR date formatting)
SELECT TO_CHAR(created_at, 'YYYY-MM') AS month,
       COUNT(*)                       AS requests
FROM service_requests
GROUP BY month
ORDER BY month;


