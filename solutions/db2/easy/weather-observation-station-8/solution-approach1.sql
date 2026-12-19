-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-8/problem?isFullScreen=true
-- Problem     Weather Observation Station 8
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    db2
-- Status      Accepted
-- Submitted   2026-12-19, 09:22 p.m.
-- Technique   regex-free-string-filtering
-- Time        O(N)
-- Space       O(N)
-- Insight     The query filters unique city names by checking if the first and last characters, extracted via SUBSTR and normalized with LOWER, exist within the set of defined vowels.
-- Interview   Before: "How would you filter strings based on specific character positions?" After: "I use SUBSTR to isolate the first and last characters, then validate them against a vowel set. This O(N) approach ensures uniqueness with DISTINCT while handling case-insensitivity via LOWER, effectively meeting the problem's constraints."
-- Pitfalls    (1) Failing to use DISTINCT results in duplicate city names, violating the problem requirement.  (2) Using incorrect indices for SUBSTR in DB2, which is 1-indexed, leads to wrong character extraction.  (3) Neglecting the LOWER function causes the query to miss cities starting or ending with uppercase vowels.
-- ──────────────────────────────────────────────────


/*
    Enter your query here and follow these instructions:
    1. Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
    2. The AS keyword causes errors, so follow this convention: "Select t.Field From table1 t" instead of "select t.Field From table1 AS t"
    3. Type your code immediately after comment. Don't leave any blank line.
*/

SELECT DISTINCT CITY
FROM STATION
WHERE LOWER(SUBSTR(CITY, 1, 1)) IN ('a', 'e', 'i', 'o', 'u')
AND LOWER(SUBSTR(CITY, LENGTH(CITY), 1)) IN ('a', 'e', 'i', 'o', 'u');
