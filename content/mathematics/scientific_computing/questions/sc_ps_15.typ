#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider the linear advection equation $u_t + a u_x = 0$ ($a > 0$) on the real line with initial condition $u(x, 0) = u^0 (x)$. Which expression gives the exact solution?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$u(x, t) = e^(-a t) u^0 (x)$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$u(x, t) = u^0 (x)$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$u(x, t) = u^0 (x + a t)$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$u(x, t) = u^0 (x - a t)$.

#expl_page(include "../explanations/sc_ps_15.typ")
#formulae_page(include "../formulae/sc_ps_15.typ")
#steps_page(include "../solution_steps/sc_ps_15.typ")
#prereq_page(include "../prerequisites/sc_ps_15.typ")
