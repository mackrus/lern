#set text(size: 20pt)
*Solution Steps Walkthrough:*

1. Convert the query point $(x, t) = (0.22, 0.5)$ to grid index $j$ and step count $N_t$.
2. Store a copy of the old array (or old right neighbor `ur`) so updates do not mix levels $n$ and $n+1$.
3. Evaluate $a(x_j)$ and staggered values $a(x_j plus.minus h/2)$ inside the loop.
4. Keep $u_0 = u_N = 0$ at every time step and read off $u_j$ after step $N_t$.
