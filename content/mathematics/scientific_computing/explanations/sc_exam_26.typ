#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Because $a(x)$ depends only on $x$ (not $t$), differentiating $u_t = -a(x) u_x$ with respect to $t$ gives
$ u_(t t) = -a(x) (u_t)_x = -a(x) (-a(x) u_x)_x = a(x) (a(x) u_x)_x. $
Substituting into the Taylor expansion and applying centered differences $Delta_0 / (2 h)$ for $u_x$ and $delta_x (a delta_x u)/h^2$ for $(a u_x)_x$ gives the variable-speed Lax–Wendroff scheme:
$ u_j^(n+1) = u_j^n - (Delta t)/(2 h) a_j Delta_0 u_j^n + (Delta t^2)/(2 h^2) a_j [a_(j+1/2) (u_(j+1)^n - u_j^n) - a_(j-1/2) (u_j^n - u_(j-1)^n)]. $
