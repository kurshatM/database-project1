-- Query 1: Three-Table Join
-- File: query1_three_table_join.sql
-- ================================================
-- DESCRIPTION:
-- This query retrieves all jobs that have been assigned
-- a technician, showing the client name and technician
-- name by joining the Job table to the Person table twice
-- (once for the client, once for the technician).
--
-- TABLES USED: Job, Person (as client), Person (as technician)
--
-- EXPECTED OUTPUT:
-- jobId | description                   | status      | clientName    | technicianName
-- ------|-------------------------------|-------------|---------------|---------------
-- 1     | AC unit not cooling           | Completed   | Alice Johnson | Mike Rivera
-- 2     | Outlet sparking in kitchen    | Completed   | Bob Martinez  | Nina Scott
-- 3     | Leaking bathroom faucet       | Completed   | Carol Chen    | Oscar Nguyen
-- 4     | Dishwasher not draining       | Completed   | David Kim     | Paula Adams
-- 5     | Install home network          | Completed   | Emily Davis   | Quinn Harris
-- 6     | Furnace making noise          | Completed   | Alice Johnson | Mike Rivera
-- 7     | Toilet running constantly     | Completed   | Frank Wilson  | Rachel Turner
-- 8     | Solar panel inspection        | Completed   | Grace Lee     | Sam Cooper
-- 9     | Garbage disposal jammed       | In Progress | Henry Brown   | Tina Brooks
-- 10    | Rewire basement lights        | In Progress | Carol Chen    | Paula Adams
-- 11    | AC maintenance checkup        | Assigned    | Bob Martinez  | Mike Rivera
-- 12    | Pipe burst in basement        | Assigned    | David Kim     | Oscar Nguyen
--
-- NOTE: Jobs 13, 14, 15 are excluded because technicianId IS NULL
SELECT 
    j.jobId,
    j.description,
    j.status,
    client.name AS clientName,
    tech.name AS technicianName
FROM Job j
JOIN Person client ON j.clientId = client.personId
JOIN Person tech ON j.technicianId = tech.personId
WHERE j.technicianId IS NOT NULL;
