#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

For the linear advection equation with smooth variable speed $a(x)$, $u_t + a(x) u_x = 0$, what is the correct expression for $u_(t t)$ used in the Taylor expansion $u(x, t + Delta t) = u + Delta t u_t + (Delta t^2)/2 u_(t t) + cal(O)(Delta t^3)$ to derive the Lax–Wendroff method?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$u_(t t) = a(x)^2 u_(x x)$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$u_(t t) = a(x) (a(x) u_x)_x$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$u_(t t) = -a(x) (a(x) u_x)_x$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$u_(t t) = (a(x)^2 u_x)_x$

#expl_page(include "../explanations/sc_exam_26.typ")
#formulae_page(include "../formulae/sc_exam_26.typ")
#steps_page(include "../solution_steps/sc_exam_26.typ")
#prereq_page(include "../prerequisites/sc_exam_26.typ")
