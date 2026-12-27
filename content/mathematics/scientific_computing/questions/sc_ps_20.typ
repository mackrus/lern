#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider the SBP-SAT discretization of $u_t + a u_x = 0$ ($a > 0$, $u(0, t) = g(t)$) on $x_j = j h$ ($j = 0, dots, N$, $N h = L$):
$ (dif bold(u))/(dif t) + a D bold(u) = H^(-1) alpha hat(bold(e))_0 (g - u_0), $
where $D = H^(-1) Q$ is a first-derivative SBP operator satisfying $D bold(1) = bold(0)$ and $(bold(v), D bold(u))_H + (D bold(v), bold(u))_H = v_N u_N - v_0 u_0$. Define discrete mass $M(t) = bold(1)^T H bold(u)(t)$. Which value of $alpha$ matches the continuous mass balance $(dif M)/(dif t) = a (g - u_N)$?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$alpha = -a$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$alpha = a / 2$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$alpha = 2 a$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$alpha = a$.

#expl_page(include "../explanations/sc_ps_20.typ")
#formulae_page(include "../formulae/sc_ps_20.typ")
#steps_page(include "../solution_steps/sc_ps_20.typ")
#prereq_page(include "../prerequisites/sc_ps_20.typ")
