#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Let $u(x, t)$ be a sufficiently smooth exact solution of $u_t = kappa u_(x x)$. Define the local truncation error of the leapfrog scheme by
$ tau_j^n = (u(x_j, t_(n+1)) - u(x_j, t_(n-1))) / (2 Delta t) - kappa (u(x_(j+1), t_n) - 2 u(x_j, t_n) + u(x_(j-1), t_n)) / h^2. $
Which expression gives the correct leading terms of $tau_j^n$ (all derivatives evaluated at $(x_j, t_n)$)?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$tau_j^n = (Delta t)/2 u_(t t) - (kappa h^2)/12 u_(x x x x) + cal(O)(Delta t^2 + h^4)$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$tau_j^n = (Delta t^2)/6 u_(t t t) - (kappa h^2)/12 u_(x x x x) + cal(O)(Delta t^4 + h^4)$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$tau_j^n = (Delta t^2)/6 u_(t t t) + (kappa h^2)/12 u_(x x x x) + cal(O)(Delta t^4 + h^4)$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$tau_j^n = (Delta t^2)/2 u_(t t t) - (kappa h^2)/6 u_(x x x x) + cal(O)(Delta t^4 + h^4)$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$tau_j^n = (Delta t^2)/6 u_(t t t) - (kappa h)/2 u_(x x x) + cal(O)(Delta t^4 + h^2)$.

#expl_page(include "../explanations/sc_exam_14.typ")
#formulae_page(include "../formulae/sc_exam_14.typ")
#steps_page(include "../solution_steps/sc_exam_14.typ")
#prereq_page(include "../prerequisites/sc_exam_14.typ")
