#set text(size: 20pt)
*Solution Steps Walkthrough:*

1. Write the upwind update as a weighted combination of $u_j^n$ and $u_(j-1)^n$.
2. Require both weights to be nonnegative to enforce monotonicity and stability.
