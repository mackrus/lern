#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Applying Fourier (von Neumann) analysis with dimensionless wave number $xi = k h$ to the leapfrog heat scheme
$ u_j^(n+1) = u_j^(n-1) + mu (u_(j+1)^n - 2 u_j^n + u_(j-1)^n), quad mu = (2 kappa Delta t)/h^2, $
which equation determines the amplification factors $rho(xi)$?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$rho = 1 - 4 mu sin^2 (xi / 2)$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$rho^2 - 4 mu sin^2 (xi / 2) rho - 1 = 0$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$rho^2 + 2 mu sin^2 (xi / 2) rho - 1 = 0$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$rho^2 + 4 mu sin^2 (xi / 2) rho - 1 = 0$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$rho^2 + 4 mu sin^2 (xi / 2) rho + 1 = 0$.

#expl_page(include "../explanations/sc_exam_15.typ")
#formulae_page(include "../formulae/sc_exam_15.typ")
#steps_page(include "../solution_steps/sc_exam_15.typ")
#prereq_page(include "../prerequisites/sc_exam_15.typ")
