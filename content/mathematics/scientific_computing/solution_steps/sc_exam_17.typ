#set text(size: 20pt)
*Solution Steps Walkthrough:*

1. Express the explicit update in terms of discrete interface fluxes $F_(j+1/2)^n = -kappa (u_(j+1)^n - u_j^n)/h$.
2. Compare the coefficient in front of $F_(1/2)^n$ and $F_(M-1/2)^n$ in the boundary updates versus the interior sum.
3. Interpret the factor of $1/2$ geometrically as a half control volume at each endpoint.
