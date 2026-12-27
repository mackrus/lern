#set text(size: 20pt)
*Solution Steps Walkthrough:*

1. Substitute the Fourier mode $u_j^n = rho^n e^(i j xi)$ into the FTCS advection scheme.
2. Simplify using $e^(i xi) - e^(-i xi) = 2 i sin xi$.
3. Compute $|rho(xi)|^2$ and test whether $|rho(xi)| <= 1$ can hold for all $xi$.
