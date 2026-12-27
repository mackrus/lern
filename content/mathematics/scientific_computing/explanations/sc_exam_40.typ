#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

For $F(u) = u^3 / 3$, the characteristic speed is $F'(u) = u^2 >= 0$.
- *Local LF (Rusanov):* $alpha_"loc" (u_L, u_R) = max_(s in [min(u_L, u_R), max(u_L, u_R)]) |s^2| = max{u_L^2, u_R^2}$, since $s^2$ is convex and attains its maximum at an endpoint of the interval.
- *Global LF:* $alpha_"glob" = max_(u in [0, 1]) u^2 = 1$.

Because the numerical dissipation term is $-alpha/2 (u_R - u_L)$ and $alpha_"loc" <= alpha_"glob" = 1$ everywhere (strictly smaller wherever both states are below $1$), *global LF introduces more numerical diffusion*.

By telescoping cancellation of the shared interface fluxes under periodic boundary conditions, both methods conserve the exact initial mass $M^0 = (0.5 - 0.2) times 1 = 0.3$ up to floating-point roundoff.
