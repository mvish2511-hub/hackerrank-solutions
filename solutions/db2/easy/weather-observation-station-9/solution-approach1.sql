-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-9/problem?isFullScreen=true
-- Problem     Weather Observation Station 9
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    db2
-- Status      Accepted
-- Submitted   2026-12-19, 09:23 p.m.
-- Technique   distinct-substring-filtering
-- Time        O(N)
-- Space       O(N)
-- Insight     The query filters unique city names by extracting the first character and excluding those matching any vowel in the set.
-- Interview   Before: "How do I filter rows based on the first character?" After: "Use SUBSTR to isolate the first character and NOT IN to exclude vowels, ensuring O(N) time complexity to scan the table and DISTINCT to handle duplicates."
-- Pitfalls    (1) Failing to use DISTINCT results in duplicate city names, violating the problem requirement.  (2) Neglecting the LOWER function causes the query to miss uppercase vowels at the start of city names.
-- ──────────────────────────────────────────────────


/*
    Enter your query here and follow these instructions:
    1. Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
    2. The AS keyword causes errors, so follow this convention: "Select t.Field From table1 t" instead of "select t.Field From table1 AS t"
    3. Type your code immediately after comment. Don't leave any blank line.
*/

SELECT DISTINCT CITY
FROM STATION
WHERE LOWER(SUBSTR(CITY, 1, 1))
NOT IN ('a', 'e', 'i', 'o', 'u');
