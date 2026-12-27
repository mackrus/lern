#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

For the explicit central-difference method applied to the 2D heat equation $u_t = kappa (u_(x x) + u_(y y))$, define $mu_1 = (kappa Delta t)/h_1^2$ and $mu_2 = (kappa Delta t)/h_2^2$. Which condition guarantees von Neumann stability?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$mu_1 <= 1/2$ and $mu_2 <= 1/2$ independently are sufficient.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$mu_1 + mu_2 <= 1/2$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$mu_1 + mu_2 <= 1$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$mu_1 mu_2 <= 1/2$.

#expl_page(include "../explanations/sc_ps_14.typ")
#formulae_page(include "../formulae/sc_ps_14.typ")
#steps_page(include "../solution_steps/sc_ps_14.typ")
#prereq_page(include "../prerequisites/sc_ps_14.typ")
