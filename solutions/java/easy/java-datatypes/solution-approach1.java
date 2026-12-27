// ──────────────────────────────────────────────────
// Link        https://www.hackerrank.com/challenges/java-datatypes/problem?isFullScreen=true
// Problem     Java Datatypes
// Difficulty  Easy
// Subdomain   Introduction
// Platform    HackerRank
// Language    java
// Status      Accepted
// Submitted   2026-12-27, 04:04 p.m.
// Technique   try-catch-primitive-range-check
// Time        O(T)
// Space       O(1)
// Insight     The implementation uses a try-catch block to handle inputs exceeding the long primitive range, while checking each integer type's signed bounds sequentially to determine compatibility.
// Interview   Before: "How do I check if a number fits in multiple Java types?" After: "Use sequential range checks for byte, short, int, and long. Since inputs can exceed long, wrap the input in a try-catch block to handle exceptions in O(T) time, ensuring we catch values that cannot be fitted anywhere."
// Pitfalls    (1) Failing to use the 'l' suffix on the long literal constant for the lower bound, which causes a compilation error.  (2) Incorrectly assuming that catching an exception is only for non-numeric input rather than overflow beyond the long type.  (3) Ordering the print statements incorrectly, as the problem requires outputting types in increasing order of size.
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



