-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-4/problem?isFullScreen=true
-- Problem     Weather Observation Station 4
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    db2
-- Status      Accepted
-- Submitted   2026-12-11, 10:19 p.m.
-- Technique   aggregate-difference-query
-- Time        O(N)
-- Space       O(1)
-- Insight     The query calculates the difference between the total count of city entries and the count of unique city entries by subtracting the result of two aggregate functions.
-- Interview   Before: "How would you find the number of duplicate city names?" After: "I would subtract the count of distinct cities from the total count of cities, which runs in O(N) time complexity to scan the table once."
-- Pitfalls    (1) Failing to account for the difference between COUNT(CITY) which includes duplicates and COUNT(DISTINCT CITY) which excludes them.  (2) Assuming the query requires grouping by city when a simple scalar subtraction is sufficient.
-- ──────────────────────────────────────────────────


/*
    Enter your query here and follow these instructions:
    1. Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
    2. The AS keyword causes errors, so follow this convention: "Select t.Field From table1 t" instead of "select t.Field From table1 AS t"
    3. Type your code immediately after comment. Don't leave any blank line.
*/
SELECT COUNT(CITY) - COUNT(DISTINCT CITY) FROM STATION;
