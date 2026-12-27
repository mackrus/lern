#set text(size: 20pt)
*Solution Steps Walkthrough:*

1. Count the grid points that are not fixed by Dirichlet BCs ($i in {0,1,2,3}, j in {1,2,3}$).
2. Compare entries $A_(0,1)$ and $A_(1,0)$ to check symmetry.
3. Check the signs and row-sum margin $|A_(i i)| - sum_(j != i) |A_(i j)|$ at both interior and Neumann rows.
