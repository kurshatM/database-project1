-- Query 6: PARTITION BY (Advanced Window Function)
-- File: query6_partition_by.sql
-- ================================================
-- DESCRIPTION:
-- This query ranks technicians within their region by
-- how many jobs they have been assigned. PARTITION BY
-- resets the ranking for each region, so each region
-- has its own independent ranking starting from 1.
-- This is a window function, which cannot be achieved
-- with a plain GROUP BY.
--
-- TABLES USED: Technician, Person, Region, Job
--
-- EXPECTED OUTPUT:
-- personId | name          | regionId | totalJobs | rankInRegion
-- ---------|---------------|----------|-----------|-------------
-- 13       | Mike Rivera   | 1        | 3         | 1
-- 14       | Nina Scott    | 1        | 1         | 2
-- 15       | Oscar Nguyen  | 2        | 2         | 1
-- 16       | Paula Adams   | 2        | 2         | 1
-- 17       | Quinn Harris  | 3        | 1         | 1
-- 18       | Rachel Turner | 3        | 1         | 1
-- 19       | Sam Cooper    | 4        | 1         | 1
-- 20       | Tina Brooks   | 5        | 1         | 1
--
-- NOTE: Technicians 15 and 16 both rank 1 in region 2
--       because they have equal job counts. This is how
--       RANK() handles ties — both get rank 1.
SELECT 
    t.personId,
    p.name,
    t.regionId,
    COUNT(j.jobId) AS totalJobs,
    RANK() OVER (PARTITION BY t.regionId ORDER BY COUNT(j.jobId) DESC) AS rankInRegion
FROM Technician t
JOIN Person p ON t.personId = p.personId
LEFT JOIN Job j ON t.personId = j.technicianId
GROUP BY t.personId, p.name, t.regionId;

