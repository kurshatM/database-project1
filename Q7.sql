-- Query 7: CTE - Common Table Expression (Advanced)
-- File: query7_cte.sql
-- ================================================
-- DESCRIPTION:
-- This query uses a CTE (WITH clause) to first calculate
-- the average rating per job from the Review table, then
-- joins that result to the Job table to show only jobs
-- with an average rating above 3. CTEs make complex queries
-- easier to read by breaking them into named steps.
--
-- TABLES USED: Review, Job
--
-- EXPECTED OUTPUT:
-- jobId | description                | avgRating
-- ------|----------------------------|----------
-- 2     | Outlet sparking in kitchen | 4.0
-- 4     | Dishwasher not draining    | 5.0
-- 5     | Install home network       | 4.0
-- 7     | Toilet running constantly  | 5.0
-- 8     | Solar panel inspection     | 4.0
--
-- NOTE:
-- Job 1  has ratings 5 and 1, averaging to 3.0 -> excluded (not > 3)
-- Job 3  has rating 3, averaging to 3.0         -> excluded (not > 3)
-- Job 6  has rating 2, averaging to 2.0         -> excluded (not > 3)
-- Jobs 9-15 have no reviews                     -> excluded (no match)
WITH JobAvgRating AS (
    SELECT jobId, ROUND(AVG(rating), 1) AS avgRating
    FROM Review
    GROUP BY jobId
)
SELECT j.jobId, j.description, jar.avgRating
FROM Job j
JOIN JobAvgRating jar ON j.jobId = jar.jobId
WHERE jar.avgRating > 3;
