#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Because the PDE is second-order in time, take the $L^2$ inner product with $u_t$:
$ (u_(t t), u_t) = c^2 (u_(x x), u_t) - beta (u_t, u_t). $
Compute each term:
- $(u_(t t), u_t) = 1/2 dif/(dif t) norm(u_t)_(L^2)^2$,
- $(u_(x x), u_t) = [u_x u_t]_0^b - integral_0^b u_x u_(x t) dif x = [u_x u_t]_0^b - 1/2 dif/(dif t) norm(u_x)_(L^2)^2$,
- $(u_t, u_t) = norm(u_t)_(L^2)^2$.

Rearranging yields
$ 1/2 dif/(dif t) (norm(u_t)_(L^2)^2 + c^2 norm(u_x)_(L^2)^2) = c^2 [u_x u_t]_0^b - beta norm(u_t)_(L^2)^2. $
Differentiating $u(0, t) = 0$ in time gives $u_t (0, t) = 0$, so the left boundary term vanishes. At $x = b$, $c^2 u_x (b, t) = -gamma u_t (b, t)$, giving $c^2 u_x (b, t) u_t (b, t) = -gamma u_t (b, t)^2$. Thus:
$ 1/2 dif/(dif t) (norm(u_t)_(L^2)^2 + c^2 norm(u_x)_(L^2)^2) = -gamma u_t (b, t)^2 - beta norm(u_t)_(L^2)^2. $
