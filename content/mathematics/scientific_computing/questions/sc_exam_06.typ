#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider the semidiscrete SBP-SAT approximation of the wave equation with $c > 0$:
$ (dif^2 bold(u))/(dif t^2) = c^2 D_2 bold(u) + H^(-1) bold(e)_0 (alpha_0 bold(e)_0^T S bold(u) + gamma_0 bold(e)_0^T (dif bold(u))/(dif t)) + H^(-1) bold(e)_N (alpha_N bold(e)_N^T S bold(u) + gamma_N bold(e)_N^T (dif bold(u))/(dif t)), $
where $H D_2 = -M + B S$ with $B = bold(e)_N bold(e)_N^T - bold(e)_0 bold(e)_0^T$, symmetric positive definite $H$, and symmetric positive semidefinite $M$. With discrete energy $E_h (t) = 1/2 (norm((dif bold(u))/(dif t))_H^2 + c^2 bold(u)^T M bold(u))$, which parameter choice guarantees $(dif E_h)/(dif t) <= 0$?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$alpha_0 = -c^2, quad alpha_N = c^2, quad gamma_0 <= 0, quad gamma_N <= 0$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$alpha_0 = c^2, quad alpha_N = -c^2, quad gamma_0 >= 0, quad gamma_N >= 0$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$alpha_0 = c^2, quad alpha_N = -c^2, quad gamma_0 <= 0, quad gamma_N <= 0$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$alpha_0 = c^2, quad alpha_N = c^2, quad gamma_0 <= 0, quad gamma_N <= 0$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$alpha_0 = -c^2, quad alpha_N = -c^2, quad gamma_0 >= 0, quad gamma_N <= 0$.

#expl_page(include "../explanations/sc_exam_06.typ")
#formulae_page(include "../formulae/sc_exam_06.typ")
#steps_page(include "../solution_steps/sc_exam_06.typ")
#prereq_page(include "../prerequisites/sc_exam_06.typ")
