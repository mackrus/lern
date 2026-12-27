#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider $u_t + F(u)_x = 0$ with $F(u) = u^4 / 4$ and periodic boundary conditions, where initial cell averages satisfy $-1 <= overline(u)_j^0 <= 2$. The equation is discretized using FVM with the global Lax–Friedrichs numerical flux. What is the least restrictive time-step condition guaranteeing $-1 <= overline(u)_j^n <= 2$ for all $j$ and $n$?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$Delta t <= h / 2$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$Delta t <= h / 4$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$Delta t <= h / 16$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$Delta t <= h$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$Delta t <= h / 8$.

#expl_page(include "../explanations/sc_exam_39.typ")
#formulae_page(include "../formulae/sc_exam_39.typ")
#steps_page(include "../solution_steps/sc_exam_39.typ")
#prereq_page(include "../prerequisites/sc_exam_39.typ")
