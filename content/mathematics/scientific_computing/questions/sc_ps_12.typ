#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

For the explicit FTCS scheme for the 1D heat equation $u_t = kappa u_(x x)$, let $mu = (kappa Delta t)/h^2$. Which condition guarantees von Neumann stability?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$mu <= 1/2$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$mu >= 1/2$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
There is no restriction on $mu$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$mu <= 1$.

#expl_page(include "../explanations/sc_ps_12.typ")
#formulae_page(include "../formulae/sc_ps_12.typ")
#steps_page(include "../solution_steps/sc_ps_12.typ")
#prereq_page(include "../prerequisites/sc_ps_12.typ")
