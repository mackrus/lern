#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Which statement about the Backward Euler method for the one-dimensional heat equation $u_t = kappa u_(x x)$ is correct?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
It is conditionally stable and second-order accurate in time.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
It is unconditionally stable and first-order accurate in time.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
It is unconditionally stable and second-order accurate in time.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
It is unstable for large time steps.

#expl_page(include "../explanations/sc_ps_13.typ")
#formulae_page(include "../formulae/sc_ps_13.typ")
#steps_page(include "../solution_steps/sc_ps_13.typ")
#prereq_page(include "../prerequisites/sc_ps_13.typ")
