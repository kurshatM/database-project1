-- Query 5: CASE/WHEN (Advanced)
-- File: query5_case_when.sql
-- ================================================
-- DESCRIPTION:
-- This query retrieves all reviews and adds a human-readable
-- label for each rating using a CASE/WHEN expression.
-- Instead of showing just a number, it translates the
-- rating into Excellent, Good, Average, or Poor.
--
-- TABLES USED: Review
--
-- EXPECTED OUTPUT:
-- reviewId | jobId | rating | ratingLabel
-- ---------|-------|--------|------------
-- 1        | 1     | 5      | Excellent
-- 2        | 2     | 4      | Good
-- 3        | 3     | 3      | Average
-- 4        | 4     | 5      | Excellent
-- 5        | 5     | 4      | Good
-- 6        | 6     | 2      | Poor
-- 7        | 7     | 5      | Excellent
-- 8        | 8     | 4      | Good
-- 9        | 1     | 1      | Poor
-- 10       | 7     | 5      | Excellent
--
-- NOTE: Returns 10 rows, one for each review in the database.
 SELECT 
    reviewId,
    jobId,
    rating,
    CASE
        WHEN rating = 5 THEN "Excellent"
        WHEN rating = 4 THEN "Good"
        WHEN rating = 3 THEN "Average"
        ELSE "Poor"
    END AS ratingLabel
FROM Review;
