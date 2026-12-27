#set text(size: 20pt)
*Solution Steps Walkthrough:*

1. State the interior FTCS positivity condition in terms of $mu = Delta t / h^2$.
2. For Case I, solve the forward-difference Robin equation for $u_0^n$ and substitute into the $j = 1$ update; check coefficient signs and sum.
3. For Case II, solve the centered-difference Robin equation for the ghost value $u_(-1)^n$ and substitute into the $j = 0$ update.
4. Set every homogeneous coefficient $>= 0$ to obtain the bound on $Delta t$ in each case.
