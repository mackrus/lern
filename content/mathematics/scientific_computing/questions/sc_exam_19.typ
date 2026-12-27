#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider the FTCS scheme for the advection–diffusion equation $u_t + a u_x = kappa u_(x x)$ ($a in RR$, $kappa > 0$):
$ u_j^(n+1) = u_j^n - nu / 2 (u_(j+1)^n - u_(j-1)^n) + mu (u_(j+1)^n - 2 u_j^n + u_(j-1)^n), $
where $nu = (a Delta t)/h$ and $mu = (kappa Delta t)/h^2$. Which expression gives the squared modulus $|rho(xi)|^2$ of the Fourier amplification factor?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$|rho(xi)|^2 = (1 - 4 mu sin^2 xi)^2 + nu^2 sin^2 (xi / 2)$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$|rho(xi)|^2 = (1 - 4 mu sin^2 (xi / 2) - nu sin xi)^2$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$|rho(xi)|^2 = (1 - 4 mu sin^2 (xi / 2))^2 + nu^2 sin^2 xi$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$|rho(xi)|^2 = (1 - 4 mu sin^2 (xi / 2))^2 - nu^2 sin^2 xi$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$|rho(xi)|^2 = (1 - 2 mu sin^2 (xi / 2))^2 + nu^2 sin^2 xi$.

#expl_page(include "../explanations/sc_exam_19.typ")
#formulae_page(include "../formulae/sc_exam_19.typ")
#steps_page(include "../solution_steps/sc_exam_19.typ")
#prereq_page(include "../prerequisites/sc_exam_19.typ")
