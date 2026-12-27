#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Divide by $i$ (multiply by $-i$): $u_t = i kappa u_(x x) - i V(x) u$. Taking the complex inner product with $u$ and using $dif/(dif t) norm(u)_(L^2)^2 = 2 "Re"(u_t, u)$:
$ 1/2 dif/(dif t) norm(u)_(L^2)^2 = "Re"(i kappa (u_(x x), u) - i (V u, u)). $
Because $V(x)$ is real, $(V u, u) = integral_0^b V(x) |u|^2 dif x in RR$, so $"Re"(-i (V u, u)) = 0$.

Integrating by parts gives $(u_(x x), u) = [u_x overline(u)]_0^b - norm(u_x)_(L^2)^2$. Since $norm(u_x)_(L^2)^2 in RR$, it drops out of $"Re"(i kappa dot)$. Using $"Re"(i z) = -"Im"(z)$:
$ 1/2 dif/(dif t) norm(u)_(L^2)^2 = -kappa "Im"[u_x overline(u)]_0^b. $
Note that periodic, homogeneous Dirichlet, homogeneous Neumann, or real Robin conditions make $u_x overline(u)$ real and conserve the $L^2$ norm.

For the complex Robin conditions $u_x (0) = i alpha_0 u(0)$ and $u_x (b) = i alpha_b u(b)$:
$ u_x (b) overline(u(b)) = i alpha_b |u(b)|^2, quad u_x (0) overline(u(0)) = i alpha_0 |u(0)|^2. $
Hence
$ 1/2 dif/(dif t) norm(u)_(L^2)^2 = -kappa (alpha_b |u(b)|^2 - alpha_0 |u(0)|^2) = kappa alpha_0 |u(0)|^2 - kappa alpha_b |u(b)|^2. $
Since $kappa > 0$, this is $<= 0$ for all solutions if $alpha_0 <= 0$ and $alpha_b >= 0$.
