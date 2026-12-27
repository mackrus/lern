#set text(size: 20pt)
*Solution Steps Walkthrough:*

1. Multiply the wave equation by $u_t$ (not $u$) and integrate over $(0, b)$.
2. Integrate the $c^2 u_(x x) u_t$ term by parts once.
3. Combine the two time-derivative integrals into $1/2 dif/(dif t) (norm(u_t)_(L^2)^2 + c^2 norm(u_x)_(L^2)^2)$.
4. Differentiate the left Dirichlet condition in time to evaluate the term at $x = 0$.
5. Substitute the right absorbing boundary condition directly into the $x = b$ boundary product.
