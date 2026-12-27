#set text(size: 20pt)
*Solution Steps Walkthrough:*

1. Compute $F'(u)$ and maximize $|F'(s)|$ on $[min(u_L, u_R), max(u_L, u_R)]$ (local) and on $[0, 1]$ (global).
2. Compare the size of $alpha_"loc"$ and $alpha_"glob"$ to determine which method adds more numerical diffusion.
3. Compute the exact initial mass $M^0$ and apply periodic telescoping flux cancellation.
