#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

In quasilinear form, $u_t + F'(u) u_x = 0$, where $F'(u)$ is the local characteristic speed.
- The equation is linear iff $F'(u) = a$ is constant, i.e. $F(u) = a u + b$.
- For nonlinear $F$, different solution values propagate at different speeds $F'(u)$, so faster waves can overtake slower ones and form *shocks even from smooth initial data*.
- At $x = 0$, characteristics enter the domain (inflow) when $F'(u) > 0$ and leave (outflow) when $F'(u) < 0$. (Unlike linear PDEs, the boundary type can even change in time as $u$ evolves.)
