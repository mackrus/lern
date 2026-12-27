#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider the heat equation $u_t = kappa u_(x x)$ on $(0, b)$ with $u_x (0, t) = g(t)$ and $u_x (b, t) + beta u(b, t) = 0$, where $kappa > 0$ and $beta > 0$. Let $D_2$ be a second-derivative SBP operator satisfying $H D_2 = -M + B S$ with $B = bold(e)_N bold(e)_N^T - bold(e)_0 bold(e)_0^T$, symmetric positive definite $H$, and symmetric positive semidefinite $M$. Consider the semidiscrete SBP-SAT scheme
$ (dif bold(u))/(dif t) = kappa D_2 bold(u) + alpha_0 H^(-1) bold(e)_0 (bold(e)_0^T S bold(u) - g(t)) + alpha_N H^(-1) bold(e)_N (bold(e)_N^T S bold(u) + beta bold(e)_N^T bold(u)). $
Which choice of $alpha_0, alpha_N$ guarantees energy stability for homogeneous data $g(t) = 0$?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$alpha_0 = -kappa, quad alpha_N = kappa$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$alpha_0 = kappa, quad alpha_N = kappa$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$alpha_0 = -kappa, quad alpha_N = -kappa$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$alpha_0 = kappa, quad alpha_N = -kappa$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$alpha_0 = 0, quad alpha_N = -kappa beta$.

#expl_page(include "../explanations/sc_exam_05.typ")
#formulae_page(include "../formulae/sc_exam_05.typ")
#steps_page(include "../solution_steps/sc_exam_05.typ")
#prereq_page(include "../prerequisites/sc_exam_05.typ")
