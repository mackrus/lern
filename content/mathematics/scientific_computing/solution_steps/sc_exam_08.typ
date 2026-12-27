#set text(size: 20pt)
*Solution Steps Walkthrough:*

1. Compute the mesh spacing $h = 1/(N+1)$ and list all half-grid locations $x_(i+1/2)$ from $i = 0$ to $i = N$.
2. Evaluate $a_(i+1/2) = a(x_(i+1/2))$ at each midpoint.
3. Rewrite the finite difference equation in row form $-a_(i-1/2) u_(i-1) + (a_(i-1/2) + a_(i+1/2)) u_i - a_(i+1/2) u_(i+1) = h^2 f_i$.
4. Assemble the $4 times 4$ symmetric tridiagonal matrix.
