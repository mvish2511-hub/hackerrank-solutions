-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-10/problem?isFullScreen=true
-- Problem     Weather Observation Station 10
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    db2
-- Status      Accepted
-- Submitted   2026-12-19, 09:24 p.m.
-- Technique   distinct-substring-filtering
-- Time        O(N)
-- Space       O(N)
-- Insight     The query extracts the final character of each city name using SUBSTR and filters out entries ending in vowels while ensuring uniqueness via DISTINCT.
-- Interview   Before: "How do I filter strings based on their last character?" After: "Use SUBSTR with LENGTH to isolate the last character, then apply NOT IN for O(N) time complexity. DISTINCT ensures the result set contains no duplicates as required by the problem statement."
-- Pitfalls    (1) Failing to use DISTINCT results in duplicate city names, violating the problem requirement.  (2) Using an incorrect index for SUBSTR might return the wrong character if the length calculation is off by one.  (3) Neglecting to normalize case with LOWER causes the filter to miss uppercase vowels at the end of city names.
-- ──────────────────────────────────────────────────


/*
    Enter your query here and follow these instructions:
    1. Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
    2. The AS keyword causes errors, so follow this convention: "Select t.Field From table1 t" instead of "select t.Field From table1 AS t"
    3. Type your code immediately after comment. Don't leave any blank line.
*/

SELECT DISTINCT CITY
FROM STATION
WHERE LOWER(SUBSTR(CITY, LENGTH(CITY), 1))
NOT IN ('a', 'e', 'i', 'o', 'u');
