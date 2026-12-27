#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

For the explicit central-difference scheme applied to $u_t + a u_x + b u_y = kappa (u_(x x) + u_(y y)) - gamma u$, which statement correctly gives $|rho(xi, eta)|^2$ and the relationship between coefficient nonnegativity and von Neumann stability?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$|rho|^2 = [1 - r - 4 mu_1 sin^2 (xi/2) - 4 mu_2 sin^2 (eta/2)]^2 + (nu_1 sin xi + nu_2 sin eta)^2$; nonnegativity is sufficient but *not* necessary for von Neumann stability.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$|rho|^2 = [1 - r - 4 mu_1 sin^2 (xi/2) - 4 mu_2 sin^2 (eta/2)]^2 + (nu_1 sin xi + nu_2 sin eta)^2$; nonnegativity is both necessary and sufficient.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$|rho|^2 = [1 - r - 4 mu_1 sin^2 (xi/2) - 4 mu_2 sin^2 (eta/2) - nu_1 sin xi - nu_2 sin eta]^2$; nonnegativity is sufficient but not necessary.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$|rho|^2 = [1 + r - 4 mu_1 sin^2 (xi/2) - 4 mu_2 sin^2 (eta/2)]^2 + (nu_1 sin xi + nu_2 sin eta)^2$; nonnegativity is necessary but not sufficient.

#expl_page(include "../explanations/sc_exam_25.typ")
#formulae_page(include "../formulae/sc_exam_25.typ")
#steps_page(include "../solution_steps/sc_exam_25.typ")
#prereq_page(include "../prerequisites/sc_exam_25.typ")
