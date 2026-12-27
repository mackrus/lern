#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider the 1D advection equation $u_t + a u_x = 0$ on $(0, 1)$ for $t >= 0$ with $u(x, 0) = u^0 (x)$ and energy $E(t) = integral_0^1 u(x, t)^2 dif x$. Which boundary condition makes the problem well-posed when $a < 0$, and what energy bound holds for $a > 0$ with $u(0, t) = g(t)$?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
For $a < 0$: prescribe $u(1, t) = g(t)$. For $a > 0$: $E(t) <= E(0) + a/2 integral_0^t g(s)^2 dif s$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
For $a < 0$: prescribe $u(1, t) = g(t)$. For $a > 0$: $E(t) <= E(0) + a integral_0^t g(s)^2 dif s$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
For $a < 0$: prescribe $u(0, t) = g(t)$. For $a > 0$: $E(t) <= E(0) - a integral_0^t g(s)^2 dif s$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
For $a < 0$: prescribe both $u(0, t)$ and $u(1, t)$. For $a > 0$: $E(t) <= E(0) + a/2 integral_0^t g(s)^2 dif s$.

#expl_page(include "../explanations/sc_ps_02.typ")
#formulae_page(include "../formulae/sc_ps_02.typ")
#steps_page(include "../solution_steps/sc_ps_02.typ")
#prereq_page(include "../prerequisites/sc_ps_02.typ")
