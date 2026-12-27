#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider the linear Schrödinger equation for complex-valued $u(x, t)$,
$ i u_t = -kappa u_(x x) + V(x) u, quad x in (0, b), quad t > 0, $
where $kappa > 0$ and $V(x) in RR$. Using the complex $L^2$ inner product $(u, v) = integral_0^b u(x) overline(v(x)) dif x$, impose the complex Robin boundary conditions
$ u_x (0, t) = i alpha_0 u(0, t), quad u_x (b, t) = i alpha_b u(b, t), quad alpha_0, alpha_b in RR. $
Which condition guarantees that $norm(u(dot, t))_(L^2)$ is non-increasing in time?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$alpha_0 >= 0$ and $alpha_b >= 0$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$alpha_0 <= 0$ and $alpha_b <= 0$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$alpha_0 <= 0$ and $alpha_b >= 0$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$alpha_0 >= 0$ and $alpha_b <= 0$.

#expl_page(include "../explanations/sc_exam_03.typ")
#formulae_page(include "../formulae/sc_exam_03.typ")
#steps_page(include "../solution_steps/sc_exam_03.typ")
#prereq_page(include "../prerequisites/sc_exam_03.typ")
