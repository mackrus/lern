#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider the backward Euler method for the 2D heat equation $u_t = kappa (u_(x x) + u_(y y))$ ($kappa > 0$) with centered spatial differences, $mu_1 = (kappa Delta t)/h_1^2$, and $mu_2 = (kappa Delta t)/h_2^2$. Which expression gives the Fourier amplification factor $rho(xi, eta)$?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$rho(xi, eta) = 1 - 4 mu_1 sin^2 (xi / 2) - 4 mu_2 sin^2 (eta / 2)$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$rho(xi, eta) = 1 / (1 - 4 mu_1 sin^2 (xi / 2) - 4 mu_2 sin^2 (eta / 2))$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$rho(xi, eta) = 1 / (1 + 4 mu_1 sin^2 (xi / 2) + 4 mu_2 sin^2 (eta / 2))$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$rho(xi, eta) = 1 / (1 + 2 mu_1 sin^2 xi + 2 mu_2 sin^2 eta)$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$rho(xi, eta) = 1 / ((1 + 4 mu_1 sin^2 (xi / 2))(1 + 4 mu_2 sin^2 (eta / 2)))$

#expl_page(include "../explanations/sc_exam_21.typ")
#formulae_page(include "../formulae/sc_exam_21.typ")
#steps_page(include "../solution_steps/sc_exam_21.typ")
#prereq_page(include "../prerequisites/sc_exam_21.typ")
