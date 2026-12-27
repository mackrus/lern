#set text(size: 20pt)
*Solution Steps Walkthrough:*

1. Calculate the dimensionless mesh ratio $mu = kappa Delta t / h^2$.
2. Eliminate the ghost node $u_(-1,j)^(n+1)$ using the centered homogeneous Neumann condition.
3. Substitute into the 2D Backward Euler five-point stencil at $(0, y_j)$.
