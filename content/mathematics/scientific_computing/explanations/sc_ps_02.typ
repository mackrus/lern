#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Multiplying $u_t + a u_x = 0$ by $2 u$ (or by $u$ and multiplying by $2$) gives $(u^2)_t + a (u^2)_x = 0$. Integrating over $(0, 1)$:
$ (dif E)/(dif t) = -a [u^2]_0^1 = -a u(1, t)^2 + a u(0, t)^2. $
- When $a > 0$, $-a u(1, t)^2 <= 0$, so prescribing $u(0, t) = g(t)$ yields $(dif E)/(dif t) <= a g(t)^2$, and integrating over $[0, t]$ gives $E(t) <= E(0) + a integral_0^t g(s)^2 dif s$. (For two solutions with identical data, their difference $w$ has $E_w (t) <= E_w (0) = 0$, proving uniqueness.)
- When $a < 0$, waves travel right-to-left, so $x = 1$ is the inflow boundary; prescribe $u(1, t) = g(t)$ to get $(dif E)/(dif t) = |a| u(1, t)^2 - |a| u(0, t)^2 <= |a| g(t)^2$.
