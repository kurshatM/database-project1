-- Query 2: Subquery
-- File: query2_subquery.sql
-- ================================================
-- DESCRIPTION:
-- This query retrieves the name and email of all people
-- who are registered as technicians. It uses a subquery
-- to first pull all personIds from the Technician table,
-- then matches them against the Person table.
--
-- TABLES USED: Person, Technician
--
-- EXPECTED OUTPUT:
-- name           | email
-- ---------------|----------------------------
-- Mike Rivera    | mike.rivera@email.com
-- Nina Scott     | nina.scott@email.com
-- Oscar Nguyen   | oscar.nguyen@email.com
-- Paula Adams    | paula.adams@email.com
-- Quinn Harris   | quinn.harris@email.com
-- Rachel Turner  | rachel.turner@email.com
-- Sam Cooper     | sam.cooper@email.com
-- Tina Brooks    | tina.brooks@email.com
--
-- NOTE: Returns 8 rows, one for each technician (personId 13-20)
SELECT name, email
FROM Person
WHERE personId IN (
    SELECT personId FROM Technician
);
