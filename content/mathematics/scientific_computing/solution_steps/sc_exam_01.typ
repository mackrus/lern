#set text(size: 20pt)
*Solution Steps Walkthrough:*

1. Multiply the PDE by $u$ and integrate over $(0, b)$.
2. Rewrite the time-derivative term using $dif/(dif t) (u^2 / 2) = u u_t$.
3. Rewrite the advection term as an exact boundary term using $(u^2 / 2)_x = u u_x$.
4. Integrate the diffusion term by parts once to separate the interior dissipation term from the boundary terms.
5. Substitute the given Robin conditions into the boundary bracket and require the coefficient of each squared endpoint value to be non-positive.
