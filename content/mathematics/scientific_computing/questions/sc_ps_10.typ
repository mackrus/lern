#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Replacing $u_j^n$ in FTCS by the neighbor average $1/2 (u_(j-1)^n + u_(j+1)^n)$ yields the classical Lax–Friedrichs scheme for $u_t + a u_x = 0$:
$ u_j^(n+1) = 1/2 (1 + nu) u_(j-1)^n + 1/2 (1 - nu) u_(j+1)^n, quad nu = (a Delta t)/h. $
What is $|rho(xi)|^2$, and when is the scheme von Neumann stable?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$|rho(xi)|^2 = cos^2 xi + (nu^2 / 4) sin^2 xi$; stable for $|nu| <= 2$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$|rho(xi)|^2 = 1 - (1 - nu^2) sin^2 xi$; stable for $|nu| <= 1$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$|rho(xi)|^2 = 1 + (1 - nu^2) sin^2 xi$; unconditionally unstable.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$|rho(xi)|^2 = 1 - 4 nu sin^2 (xi / 2)$; stable for $|nu| <= 1/2$.

#expl_page(include "../explanations/sc_ps_10.typ")
#formulae_page(include "../formulae/sc_ps_10.typ")
#steps_page(include "../solution_steps/sc_ps_10.typ")
#prereq_page(include "../prerequisites/sc_ps_10.typ")
