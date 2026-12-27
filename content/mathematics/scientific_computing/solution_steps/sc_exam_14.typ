#set text(size: 20pt)
*Solution Steps Walkthrough:*

1. Taylor-expand $u(x_j, t_n plus.minus Delta t)$ up to $Delta t^4$ and form the centered time quotient.
2. Taylor-expand $u(x_j plus.minus h, t_n)$ up to $h^5$ and form the centered second-difference quotient.
3. Subtract $kappa$ times the spatial quotient from the time quotient, paying careful attention to the minus sign.
4. Cancel $u_t - kappa u_(x x) = 0$ using the exact PDE.
