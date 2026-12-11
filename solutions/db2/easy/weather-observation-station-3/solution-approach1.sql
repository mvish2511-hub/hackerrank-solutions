-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-3/problem?isFullScreen=true
-- Problem     Weather Observation Station 3
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    db2
-- Status      Accepted
-- Submitted   2026-12-11, 10:17 p.m.
-- Technique   distinct-modulo-filtering
-- Time        O(N)
-- Space       O(N)
-- Insight     The query utilizes the modulo operator to isolate even identifiers and the distinct keyword to eliminate redundant city name entries from the result set.
-- Interview   Before: "How would you filter rows based on parity and remove duplicates?" After: "I use the MOD function to check for even IDs and the DISTINCT clause to ensure unique city names, resulting in O(N) time complexity where N is the number of rows in the STATION table."
-- Pitfalls    (1) Failing to use the DISTINCT keyword results in duplicate city names if multiple stations share the same name.  (2) Using an incorrect modulo divisor or operator syntax will cause a syntax error or return incorrect parity results.
-- ──────────────────────────────────────────────────


/*
    Enter your query here and follow these instructions:
    1. Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
    2. The AS keyword causes errors, so follow this convention: "Select t.Field From table1 t" instead of "select t.Field From table1 AS t"
    3. Type your code immediately after comment. Don't leave any blank line.
*/
SELECT DISTINCT CITY FROM STATION 
WHERE MOD(ID, 2) = 0;
