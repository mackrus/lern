#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

For the 1D first-order upwind method applied to $u_t + a u_x = 0$ with $a > 0$, define the Courant number $nu = (a Delta t)/h$. Which condition ensures stability and monotonicity?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$nu <= 2$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$nu >= 1$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
There is no CFL restriction.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$nu <= 1$.

#expl_page(include "../explanations/sc_ps_16.typ")
#formulae_page(include "../formulae/sc_ps_16.typ")
#steps_page(include "../solution_steps/sc_ps_16.typ")
#prereq_page(include "../prerequisites/sc_ps_16.typ")
