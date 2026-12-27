#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider the heat equation $u_t = kappa u_(x x)$ with $kappa > 0$. Using the centered time difference $Delta_0 / (2 Delta t)$ for $u_t$ and the centered second difference $delta^2 / h^2$ for $u_(x x)$ at $(x_j, t_n)$, with $mu = 2 kappa Delta t / h^2$, which leapfrog scheme is obtained?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$u_j^(n+1) = u_j^n + mu (u_(j+1)^n - 2 u_j^n + u_(j-1)^n)$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$u_j^(n+1) = u_j^(n-1) + mu (u_(j+1)^n - 2 u_j^n + u_(j-1)^n)$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$u_j^(n+1) = u_j^(n-1) + mu (u_(j+1)^(n-1) - 2 u_j^(n-1) + u_(j-1)^(n-1))$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$u_j^(n+1) = u_j^(n-1) + mu (u_(j+1)^(n+1) - 2 u_j^(n+1) + u_(j-1)^(n+1))$.

#expl_page(include "../explanations/sc_exam_12.typ")
#formulae_page(include "../formulae/sc_exam_12.typ")
#steps_page(include "../solution_steps/sc_exam_12.typ")
#prereq_page(include "../prerequisites/sc_exam_12.typ")
