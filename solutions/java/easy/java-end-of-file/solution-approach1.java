// ──────────────────────────────────────────────────
// Link        https://www.hackerrank.com/challenges/java-end-of-file/problem?isFullScreen=true
// Problem     Java End-of-file
// Difficulty  Easy
// Subdomain   Introduction
// Platform    HackerRank
// Language    java
// Status      Accepted
// Submitted   2026-12-27, 04:11 p.m.
// Technique   scanner-eof-loop
// Time        O(N)
// Space       O(1)
// Insight     The scanner's hasNext method provides a boolean check that terminates the loop precisely when the input stream reaches the end-of-file condition.
// Interview   Before: "I would read lines until a specific delimiter is found." After: "I use Scanner.hasNext() to process an unknown number of lines until EOF, ensuring O(N) time complexity where N is the total number of characters in the input stream."
// Pitfalls    (1) Using next() instead of nextLine() would cause the program to stop reading at the first whitespace character rather than the end of the line.  (2) Failing to increment the line counter inside the loop results in incorrect line numbering for the output format.
// ──────────────────────────────────────────────────

import java.io.*;
import java.util.*;
import java.text.*;
import java.math.*;
import java.util.regex.*;

public class Solution {

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int lineNumber = 1;
        while(sc.hasNext()){
            String line = sc.nextLine();
            System.out.println(lineNumber+" "+line);
            lineNumber++;
        }
        sc.close();
    }
}
