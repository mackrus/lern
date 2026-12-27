#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

The upwind scheme for $a > 0$ is
$ u_j^(n+1) = (1 - nu) u_j^n + nu u_(j-1)^n. $
When $0 <= nu <= 1$, both coefficients are nonnegative and sum to $1$, making $u_j^(n+1)$ a convex combination of $u_j^n$ and $u_(j-1)^n$. This guarantees both monotonicity and stability (and $|rho(xi)|^2 = 1 - 4 nu (1 - nu) sin^2 (xi / 2) <= 1$).
