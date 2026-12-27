#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Which condition guarantees that the $theta$-method for solving the 1D heat equation $u_t = kappa u_(x x)$ ($kappa > 0$, Dirichlet boundary conditions) satisfies the discrete maximum principle? Assume $0 <= theta < 1$ and $mu = (kappa Delta t)/h^2$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$mu <= 1 / (2(1 + theta))$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$mu >= 1 / (2(1 - theta))$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$mu <= (1 - theta) / 2$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The discrete maximum principle is satisfied for any $mu > 0$ whenever $theta >= 1/2$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$mu <= 1 / (2(1 - theta))$

#expl_page(include "../explanations/sc_exam_20.typ")
#formulae_page(include "../formulae/sc_exam_20.typ")
#steps_page(include "../solution_steps/sc_exam_20.typ")
#prereq_page(include "../prerequisites/sc_exam_20.typ")
