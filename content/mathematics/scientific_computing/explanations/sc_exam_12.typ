#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Discretizing $u_t = kappa u_(x x)$ at $(x_j, t_n)$ gives
$ (u_j^(n+1) - u_j^(n-1)) / (2 Delta t) = kappa (u_(j+1)^n - 2 u_j^n + u_(j-1)^n) / h^2. $
Multiplying both sides by $2 Delta t$ and substituting $mu = 2 kappa Delta t / h^2$:
$ u_j^(n+1) = u_j^(n-1) + mu (u_(j+1)^n - 2 u_j^n + u_(j-1)^n). $
Note that this is an explicit two-step method (it requires starting values at both $n = 0$ and $n = 1$).
