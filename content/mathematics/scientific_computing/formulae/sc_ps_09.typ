#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
*Key Formulae:*
- Forward time quotient: $u_t + (Delta t)/2 u_(t t) + cal(O)(Delta t^2)$
- Centered space quotient: $u_x + h^2/6 u_(x x x) + cal(O)(h^4)$
- CFL containment: $x_j - h <= x_j - a Delta t <= x_j + h$
