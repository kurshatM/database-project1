-- Query 4: Complex Search Criterion
-- File: query4_complex_search.sql
-- ================================================
-- DESCRIPTION:
-- This query finds jobs that require urgent attention.
-- It uses two logical conditions connected by OR:
--   Condition 1: Job is High priority AND not yet completed
--   Condition 2: Job status is Pending (regardless of priority)
-- This demonstrates complex search criteria using
-- multiple expressions with AND and OR connectors.
--
-- TABLES USED: Job
--
-- EXPECTED OUTPUT:
-- jobId | description                 | status   | priority
-- ------|-----------------------------|----------|----------
-- 12    | Pipe burst in basement      | Assigned | High
-- 15    | Water heater replacement    | Pending  | High
-- 13    | Install solar panels        | Pending  | Medium
-- 14    | Flickering office lights    | Pending  | Low
--
-- NOTE: Job 12 is High priority and not completed (Assigned).
--       Jobs 13, 14, 15 are all Pending regardless of priority.
SELECT jobId, description, status, priority
FROM Job
WHERE (priority = "High" AND status != "Completed")
   OR status = "Pending";
   
