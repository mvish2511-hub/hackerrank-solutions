// ──────────────────────────────────────────────────
// Link        https://www.hackerrank.com/challenges/java-static-initializer-block/problem?isFullScreen=true
// Problem     Java Static Initializer Block
// Difficulty  Easy
// Subdomain   Introduction
// Platform    HackerRank
// Language    java
// Status      Accepted
// Submitted   2026-12-27, 04:22 p.m.
// Technique   static-initializer-block-validation
// Time        O(1)
// Space       O(1)
// Insight     The static initializer block executes immediately upon class loading, ensuring that input validation for breadth and height occurs before the main method begins execution.
// Pitfalls    (1) Failing to handle the B <= 0 or H <= 0 condition exactly as specified in the problem statement.  (2) Attempting to read input inside the main method instead of the static block, which violates the requirement to perform initialization during class loading.
// ──────────────────────────────────────────────────


    static int B;
    static int H;
    static boolean flag = true;
    
    static {
        Scanner sc = new Scanner(System.in);
        B = sc.nextInt();
        H = sc.nextInt();
        sc.close();
        if (B <= 0 || H <= 0) {
            flag = false;
            System.out.println("java.lang.Exception: Breadth and height must be positive");
        }
    }
    
