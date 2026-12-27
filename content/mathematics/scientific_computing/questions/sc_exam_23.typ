#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

For the 2D backward Euler heat scheme with Dirichlet boundary conditions, $mu_1 = (kappa Delta t)/h_1^2 > 0$, and $mu_2 = (kappa Delta t)/h_2^2 > 0$, when does the scheme satisfy the discrete maximum principle?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$mu_1 + mu_2 <= 1$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$max{mu_1, mu_2} <= 1$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$mu_1 + mu_2 <= 1/2$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Unconditionally (for all $mu_1, mu_2 > 0$).

#expl_page(include "../explanations/sc_exam_23.typ")
#formulae_page(include "../formulae/sc_exam_23.typ")
#steps_page(include "../solution_steps/sc_exam_23.typ")
#prereq_page(include "../prerequisites/sc_exam_23.typ")
