-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-7/problem?isFullScreen=true
-- Problem     Weather Observation Station 7
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    db2
-- Status      Accepted
-- Submitted   2026-12-19, 09:14 p.m.
-- Technique   distinct-substring-vowel-filter
-- Time        O(N)
-- Space       O(N)
-- Insight     The query extracts the final character of each city name using SUBSTR and filters for vowels while ensuring uniqueness via the DISTINCT keyword.
-- Interview   Before: "How would you filter unique city names ending in vowels?" After: "I use DISTINCT with a SUBSTR filter on the last character, resulting in O(N) time complexity where N is the number of rows in the STATION table."
-- Pitfalls    (1) Failing to use DISTINCT results in duplicate city names, violating the problem requirement.  (2) Using an incorrect length parameter in SUBSTR may return the wrong character or an empty string if the index is out of bounds.
-- ──────────────────────────────────────────────────


/*
    Enter your query here and follow these instructions:
    1. Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
    2. The AS keyword causes errors, so follow this convention: "Select t.Field From table1 t" instead of "select t.Field From table1 AS t"
    3. Type your code immediately after comment. Don't leave any blank line.
*/

SELECT DISTINCT CITY
FROM STATION
WHERE LOWER(SUBSTR(CITY, LENGTH(CITY), 1)) IN ('a', 'e', 'i', 'o', 'u')
ORDER BY CITY;
