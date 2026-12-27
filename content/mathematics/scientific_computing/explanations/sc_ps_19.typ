#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Integrating $u_t + F(u)_x = 0$ over $V_j$ and applying the fundamental theorem of calculus:
$ dif/(dif t) integral_(V_j) u(x, t) dif x + F(u(x_(j+1/2), t)) - F(u(x_(j-1/2), t)) = 0. $
Recognizing $integral_(V_j) u dif x = h_j overline(u)_j$ and dividing by $h_j$ gives
$ (dif overline(u)_j)/(dif t) = -1/h_j [F(u(x_(j+1/2), t)) - F(u(x_(j-1/2), t))]. $
Because piecewise-constant approximations are discontinuous at cell interfaces, $F(u(x_(j+1/2), t))$ is replaced by a two-state numerical flux $hat(F)(overline(u)_j^n, overline(u)_(j+1)^n)$ that must be *consistent* with the physical flux: $hat(F)(u, u) = F(u)$.
