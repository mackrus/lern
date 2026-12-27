#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Writing the $theta$-method $(u_j^(n+1) - u_j^n)/Delta t = (kappa/h^2) [theta delta^2 u_j^(n+1) + (1 - theta) delta^2 u_j^n]$ and isolating $u_j^(n+1)$:
$ (1 + 2 theta mu) u_j^(n+1) = theta mu (u_(j-1)^(n+1) + u_(j+1)^(n+1)) + [1 - 2(1 - theta) mu] u_j^n + (1 - theta) mu (u_(j-1)^n + u_(j+1)^n). $
The right-hand coefficients sum exactly to $1 + 2 theta mu$, matching the left-hand coefficient. For $0 <= theta < 1$, all neighbor coefficients are nonnegative automatically, and the coefficient of $u_j^n$ is nonnegative iff
$ 1 - 2(1 - theta) mu >= 0 arrow.r mu <= 1 / (2(1 - theta)). $
Note that Crank–Nicolson ($theta = 1/2$) is unconditionally von Neumann stable, yet requires $mu <= 1$ for the discrete maximum principle! Only Backward Euler ($theta = 1$) satisfies the DMP unconditionally.
