#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Expanding about $(x_j, t_n)$:
$ (u(x_j, t_(n+1)) - u(x_j, t_n))/Delta t + a (u(x_(j+1), t_n) - u(x_(j-1), t_n))/(2 h) = (u_t + a u_x) + (Delta t)/2 u_(t t) + (a h^2)/6 u_(x x x) + cal(O)(Delta t^2 + h^4). $
Since $u_t + a u_x = 0$, $tau_j^n = cal(O)(Delta t + h^2)$ (consistent: first-order in time, second-order in space).

The exact domain of dependence of $(x_j, t_(n+1))$ at time $t_n$ is $x_j - a Delta t$, and the numerical stencil spans $[x_j - h, x_j + h]$. Containment gives $|a| Delta t <= h$, i.e. $|nu| <= 1$. However, von Neumann analysis gives $|rho(xi)|^2 = 1 + nu^2 sin^2 xi > 1$, proving CFL is necessary but *not* sufficient.
