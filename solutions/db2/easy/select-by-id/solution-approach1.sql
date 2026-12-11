-- ──────────────────────────────────────────────────
-- Link        https://www.hackerrank.com/challenges/select-by-id/problem?isFullScreen=true
-- Problem     Select By ID
-- Difficulty  Easy
-- Subdomain   Basic Select
-- Platform    HackerRank
-- Language    db2
-- Status      Accepted
-- Submitted   2026-12-11, 10:03 p.m.
-- Technique   select-where-clause
-- Time        O(N)
-- Space       O(1)
-- Insight     The query filters the CITY table to return all columns for the row matching the specific ID value of 1661.
-- Interview   Before: "How do I retrieve a specific record by its primary key?" After: "You use the SELECT * FROM table WHERE ID = value syntax, which performs an O(N) linear scan to locate the unique record with ID 1661."
-- Pitfalls    (1) Failing to include the asterisk to select all columns as required by the problem statement.  (2) Incorrectly specifying the table name or the ID value which leads to an empty result set.
-- ──────────────────────────────────────────────────


/*
    Enter your query here and follow these instructions:
    1. Please append a semicolon ";" at the end of the query and enter your query in a single line to avoid error.
    2. The AS keyword causes errors, so follow this convention: "Select t.Field From table1 t" instead of "select t.Field From table1 AS t"
    3. Type your code immediately after comment. Don't leave any blank line.
*/
SELECT * FROM CITY
WHERE ID = 1661;
