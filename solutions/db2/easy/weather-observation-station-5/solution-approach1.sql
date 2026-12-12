-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-5/problem?isFullScreen=true
-- Problem     Weather Observation Station 5
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    db2
-- Status      Accepted
-- Submitted   2026-12-12, 10:39 a.m.
-- Technique   order-by-length-and-alphabetical
-- Time        O(N log N)
-- Space       O(N)
-- Insight     The query sorts the city names by length and then lexicographically to isolate the first record for both the minimum and maximum length constraints.
-- Interview   Before: "How would you find the shortest and longest city names?" After: "I use two separate queries with ORDER BY on length and city name, limiting to one result each. This achieves O(N log N) time complexity, ensuring the alphabetical tie-breaking rule is satisfied for both extremes."
-- Pitfalls    (1) Failing to include the secondary alphabetical sort order, which causes incorrect results when multiple cities share the same minimum or maximum length.  (2) Assuming a single query is required when the problem statement explicitly allows two separate queries.
-- ──────────────────────────────────────────────────


/*
    Enter your query here and follow these instructions:
    1. Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
    2. The AS keyword causes errors, so follow this convention: "Select t.Field From table1 t" instead of "select t.Field From table1 AS t"
    3. Type your code immediately after comment. Don't leave any blank line.
*/
SELECT CITY, LENGTH(CITY) FROM STATION 
ORDER BY LENGTH(CITY) ASC, CITY ASC LIMIT 1;
SELECT CITY, LENGTH(CITY) FROM STATION 
ORDER BY LENGTH(CITY) DESC, CITY ASC LIMIT 1;
