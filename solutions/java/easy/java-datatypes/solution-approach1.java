// ──────────────────────────────────────────────────
// Link        https://www.hackerrank.com/challenges/java-datatypes/problem?isFullScreen=true
// Problem     Java Datatypes
// Difficulty  Easy
// Subdomain   Introduction
// Platform    HackerRank
// Language    java
// Status      Accepted
// Submitted   2026-12-27, 04:05 p.m.
// Technique   try-catch-primitive-range-check
// Time        O(T)
// Space       O(1)
// Insight     The implementation uses a try-catch block to handle inputs exceeding the long primitive range, while sequentially validating the input against the defined bounds of byte, short, int, and long.
// Pitfalls    (1) Failing to use the 'l' suffix for the long constant 9223372036854775807 causes a compilation error due to integer overflow.  (2) Using nextLong() without a try-catch block causes the program to crash when encountering inputs larger than the 64-bit signed integer limit.  (3) Incorrectly ordering the print statements violates the requirement to list data types by size.
// ──────────────────────────────────────────────────

import java.util.*;
import java.io.*;



class Solution{
    public static void main(String []argh)
    {



        Scanner sc = new Scanner(System.in);
        int t=sc.nextInt();

        for(int i=0;i<t;i++)
        {

            try
            {
                long x=sc.nextLong();
                System.out.println(x+" can be fitted in:");
                if(x>=-128 && x<=127)System.out.println("* byte");
                if(x>=-32768 && x<=32767)System.out.println("* short");
                if(x>=-2147483648 && x<=2147483647)System.out.println("* int");
                if(x>=-9223372036854775808l && x<=9223372036854775807l)System.out.println("* long");
                
            }
            catch(Exception e)
            {
                System.out.println(sc.next()+" can't be fitted anywhere.");
            }

        }
    }
}



