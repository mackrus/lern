#set text(size: 20pt)
*Solution Steps Walkthrough:*

1. Solve the centered difference approximation of $u_x (0, y_j) = q(y_j)$ for the ghost value $u_(-1,j)$.
2. Substitute the ghost value into the five-point Poisson equation centered at $(0, y_j)$.
3. Move the known $q(y_j)$ term carefully to the right-hand side, watching the minus sign in $-nabla^2 u$.
4. Count the newly unknown boundary nodes and compare the $(i=0, i=1)$ and $(i=1, i=0)$ matrix entries.
