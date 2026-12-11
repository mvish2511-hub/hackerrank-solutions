-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/japanese-cities-attributes/problem?isFullScreen=true
-- Problem     Japanese Cities' Attributes
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    db2
-- Status      Accepted
-- Submitted   2026-12-11, 10:10 p.m.
-- Technique   select-star-where-clause
-- Time        O(N)
-- Space       O(N)
-- Insight     The query retrieves all columns for rows where the COUNTRYCODE column matches the literal string 'JPN'.
-- Interview   Before: "How do I filter rows in SQL?" After: "Use the WHERE clause to restrict results based on a condition. This operation runs in O(N) time as it performs a full table scan to identify all records matching the 'JPN' country code."
-- Pitfalls    (1) Failing to use single quotes for the string literal 'JPN' causes a syntax error in standard SQL.  (2) Using SELECT * in production environments can lead to performance degradation if the table contains many columns or large data types.
-- ──────────────────────────────────────────────────


/*
    Enter your query here and follow these instructions:
    1. Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
    2. The AS keyword causes errors, so follow this convention: "Select t.Field From table1 t" instead of "select t.Field From table1 AS t"
    3. Type your code immediately after comment. Don't leave any blank line.
*/
SELECT * FROM CITY 
WHERE COUNTRYCODE = 'JPN';
