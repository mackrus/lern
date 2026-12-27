#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

For constant-coefficient linear advection $u_t + a u_x = 0$, which statement about the Lax–Wendroff method is correct?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
It is first-order accurate and monotone for every CFL number.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
It is second-order accurate in both space and time, but may produce oscillations near discontinuities.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
It is unconditionally stable for every time step.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
It is identical to the first-order upwind method.

#expl_page(include "../explanations/sc_ps_17.typ")
#formulae_page(include "../formulae/sc_ps_17.typ")
#steps_page(include "../solution_steps/sc_ps_17.typ")
#prereq_page(include "../prerequisites/sc_ps_17.typ")
