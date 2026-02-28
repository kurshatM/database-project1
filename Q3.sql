-- Query 3: GROUP BY with HAVING
-- File: query3_groupby_having.sql
-- ================================================
-- DESCRIPTION:
-- This query counts how many jobs each technician has
-- been assigned, then filters to only show technicians
-- with more than 1 job. HAVING is used instead of WHERE
-- because the filter applies to an aggregated value
-- (COUNT), not a raw column.
--
-- TABLES USED: Job
--
-- EXPECTED OUTPUT:
-- technicianId | totalJobs
-- -------------|----------
-- 13           | 3
-- 15           | 2
-- 16           | 2
--
-- NOTE:
-- technicianId 13 = Mike Rivera   (jobs 1, 6, 11)
-- technicianId 15 = Oscar Nguyen  (jobs 3, 12)
-- technicianId 16 = Paula Adams   (jobs 4, 10)
SELECT technicianId, COUNT(jobId) AS totalJobs
FROM Job
WHERE technicianId IS NOT NULL
GROUP BY technicianId
HAVING COUNT(jobId) > 1;
