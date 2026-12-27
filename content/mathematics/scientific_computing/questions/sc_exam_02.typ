#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider the PDE
$ u_t + a u_x - kappa u_(x x) - c u_(x x x) = 0, quad x in (0, b), quad t > 0, $
with $a in RR$, $kappa > 0$, and $c in RR without {0}$. Which boundary condition sets lead to an energy-stable problem ($B <= 0$) for $c < 0$ and for $c > 0$, respectively?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
For both $c < 0$ and $c > 0$: $u(0) = u(b) = u_x (b) = 0$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
For $c < 0$: $u(0) = u(b) = u_x (b) = 0$. For $c > 0$: $u(0) = u(b) = u_x (0) = 0$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
For $c < 0$: $u(0) = u(b) = u_x (0) = 0$. For $c > 0$: $u(0) = u(b) = u_x (b) = 0$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
For $c < 0$: $u(0) = u_x (0) = u_(x x) (0) = 0$. For $c > 0$: $u(b) = u_x (b) = u_(x x) (b) = 0$.

#expl_page(include "../explanations/sc_exam_02.typ")
#formulae_page(include "../formulae/sc_exam_02.typ")
#steps_page(include "../solution_steps/sc_exam_02.typ")
#prereq_page(include "../prerequisites/sc_exam_02.typ")
