#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Taking the $L^2$ inner product of the PDE with $u$, we integrate the third-order term by parts twice:
$ c integral_0^b u u_(x x x) dif x = c [u u_(x x)]_0^b - c integral_0^b u_x u_(x x) dif x = c [u u_(x x)]_0^b - c/2 [u_x^2]_0^b. $
Combining with the advection and diffusion terms gives the energy identity
$ 1/2 dif/(dif t) norm(u)_(L^2)^2 = -kappa norm(u_x)_(L^2)^2 + [u(kappa u_x + c u_(x x) - a u / 2) - c/2 u_x^2]_0^b. $
(Under periodic conditions on $u, u_x, u_(x x)$ the boundary term vanishes.)

If $u(0) = u(b) = 0$, the boundary term reduces to
$ B = -c/2 u_x (b, t)^2 + c/2 u_x (0, t)^2. $
- When $c < 0$: $+c/2 u_x (0, t)^2 <= 0$ is already dissipative, while $-c/2 u_x (b, t)^2 >= 0$ must be eliminated by prescribing $u_x (b, t) = 0$ (giving 1 BC at $x = 0$ and 2 BCs at $x = b$).
- When $c > 0$: $-c/2 u_x (b, t)^2 <= 0$ is already dissipative, while $+c/2 u_x (0, t)^2 >= 0$ must be eliminated by prescribing $u_x (0, t) = 0$ (giving 2 BCs at $x = 0$ and 1 BC at $x = b$).
