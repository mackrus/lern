#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Expand $u(x_j, t_n plus.minus Delta t)$ in time about $(x_j, t_n)$:
$ (u(x_j, t_n + Delta t) - u(x_j, t_n - Delta t)) / (2 Delta t) = u_t + (Delta t^2)/6 u_(t t t) + cal(O)(Delta t^4). $
Expand $u(x_j plus.minus h, t_n)$ in space about $(x_j, t_n)$:
$ (u(x_j + h, t_n) - 2 u(x_j, t_n) + u(x_j - h, t_n)) / h^2 = u_(x x) + h^2/12 u_(x x x x) + cal(O)(h^4). $
Subtracting $kappa$ times the spatial expansion from the time expansion and using the PDE $u_t - kappa u_(x x) = 0$:
$ tau_j^n = (Delta t^2)/6 u_(t t t) - (kappa h^2)/12 u_(x x x x) + cal(O)(Delta t^4 + h^4). $
Thus leapfrog is $cal(O)(Delta t^2 + h^2)$ consistent.
