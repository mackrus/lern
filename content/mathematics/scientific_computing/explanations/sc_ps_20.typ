#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

First apply the SBP identity with $bold(v) = bold(1)$ and $D bold(1) = bold(0)$:
$ bold(1)^T H D bold(u) = (bold(1), D bold(u))_H = u_N - u_0, $
the discrete fundamental theorem of calculus.

Differentiating $M(t) = bold(1)^T H bold(u)(t)$ and substituting the scheme (using $bold(1)^T hat(bold(e))_0 = 1$):
$ (dif M)/(dif t) = -a bold(1)^T H D bold(u) + alpha bold(1)^T hat(bold(e))_0 (g - u_0) = -a (u_N - u_0) + alpha (g - u_0) = a (g - u_N) + (a - alpha)(u_0 - g). $
Because the boundary condition is enforced weakly ($u_0$ is not necessarily equal to $g$), matching the continuous mass balance $dif/(dif t) integral_0^L u dif x = a (g(t) - u(L, t))$ for arbitrary $bold(u)$ requires $alpha = a$.
