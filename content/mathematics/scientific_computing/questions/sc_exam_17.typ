#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

For the insulated bar problem $u_t = kappa u_(x x)$ on $(0, b)$ with $u_x (0, t) = u_x (b, t) = 0$ discretized by explicit FTCS with centered ghost points on $x_j = j h$ ($j = 0, dots, M$, $h = b/M$, $mu = kappa Delta t / h^2$), the boundary updates are
$ u_0^(n+1) = (1 - 2 mu) u_0^n + 2 mu u_1^n, quad u_M^(n+1) = 2 mu u_(M-1)^n + (1 - 2 mu) u_M^n. $
Why must the discrete total heat $H^n$ use trapezoidal weights $1/2$ at the endpoints ($H^n = h [1/2 u_0^n + sum_(j=1)^(M-1) u_j^n + 1/2 u_M^n]$) to satisfy $H^(n+1) = H^n$?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Because each boundary node corresponds to a half control volume of width $h / 2$, so weighting endpoints by $1/2$ makes every internal diffusive flux cancel telescopically.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Because trapezoidal weights are required for the interior updates to remain explicit rather than implicit.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Because without $1/2$ weights a constant initial temperature does not remain constant under the scheme.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Because the discrete Neumann condition only sets the second derivative to zero at the endpoints.

#expl_page(include "../explanations/sc_exam_17.typ")
#formulae_page(include "../formulae/sc_exam_17.typ")
#steps_page(include "../solution_steps/sc_exam_17.typ")
#prereq_page(include "../prerequisites/sc_exam_17.typ")
