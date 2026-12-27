#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Multiply the PDE by $u$ and integrate over $(0, b)$:
$ integral_0^b u u_t dif x + a integral_0^b u u_x dif x = kappa integral_0^b u u_(x x) dif x. $
Using $integral_0^b u u_t dif x = 1/2 dif/(dif t) norm(u)_(L^2)^2$, $integral_0^b u u_x dif x = [u^2 / 2]_0^b$, and integrating the diffusion term by parts, $integral_0^b u u_(x x) dif x = [u u_x]_0^b - norm(u_x)_(L^2)^2$, we obtain
$ 1/2 dif/(dif t) norm(u)_(L^2)^2 = -kappa norm(u_x)_(L^2)^2 + [kappa u u_x - a u^2 / 2]_0^b. $
Under periodic boundary conditions the boundary bracket vanishes and integrating in time gives $norm(u(t))_(L^2)^2 + 2 kappa integral_0^t norm(u_x (s))_(L^2)^2 dif s = norm(u^0)_(L^2)^2 <= norm(u^0)_(L^2)^2$.

Substituting the Robin conditions $kappa u_x (0) = alpha_0 u(0)$ and $kappa u_x (b) = -alpha_b u(b)$ into the boundary term $B = [kappa u u_x - a u^2 / 2]_0^b$ gives
$ B = (-alpha_b u(b)^2 - a / 2 u(b)^2) - (alpha_0 u(0)^2 - a / 2 u(0)^2) = -(alpha_b + a / 2) u(b)^2 - (alpha_0 - a / 2) u(0)^2. $
For $B <= 0$ for all boundary values, we need $alpha_0 >= a / 2$ and $alpha_b >= -a / 2$. (Other valid non-periodic choices include homogeneous Dirichlet $u(0) = u(b) = 0$, or for $a > 0$, $u(0) = 0$ and $u_x (b) = 0$.)
