#set text(size: 20pt)
*Solution Steps Walkthrough:*

1. Take the $H$-inner product of the semidiscrete equation with $bold(u)$ (left-multiply by $bold(u)^T H$).
2. Substitute the SBP identity $H D_2 = -M + B S$ and expand $bold(u)^T B S bold(u)$.
3. Group the indefinite boundary cross-terms $u_0 (S bold(u))_0$ and $u_N (S bold(u))_N$ with the SAT penalties.
4. Solve for $alpha_0$ and $alpha_N$ to cancel both cross-terms.
5. Verify that the remaining boundary quadratic term has a non-positive sign.
