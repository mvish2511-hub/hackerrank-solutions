-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/weather-observation-station-1/problem?isFullScreen=true
-- Problem     Weather Observation Station 1
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    db2
-- Status      Accepted
-- Submitted   2026-12-11, 10:13 p.m.
-- Technique   simple-select-projection
-- Time        O(N)
-- Space       O(N)
-- Insight     The query performs a full table scan to retrieve all records from the STATION table, projecting only the CITY and STATE columns.
-- Interview   Before: "How do I extract specific columns from a database table?" After: "You use the SELECT statement followed by the column names. This operation has O(N) time complexity as it scans all N rows in the STATION table to return the requested CITY and STATE data."
-- Pitfalls    (1) Selecting columns not present in the schema will cause a compilation error.  (2) Omitting the FROM clause results in a syntax error as the source table is not defined.
-- ──────────────────────────────────────────────────


/*
    Enter your query here and follow these instructions:
    1. Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
    2. The AS keyword causes errors, so follow this convention: "Select t.Field From table1 t" instead of "select t.Field From table1 AS t"
    3. Type your code immediately after comment. Don't leave any blank line.
*/
SELECT CITY, STATE FROM STATION;
