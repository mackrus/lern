#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider the damped wave equation for real-valued $u(x, t)$:
$ u_(t t) = c^2 u_(x x) - beta u_t, quad x in (0, b), quad t > 0, $
with boundary conditions $u(0, t) = 0$ and $c^2 u_x (b, t) + gamma u_t (b, t) = 0$, where $c > 0$, $beta > 0$, and $gamma > 0$. Which of the following energy identities is correct?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$1/2 dif/(dif t) (norm(u_t)_(L^2)^2 + c^2 norm(u_x)_(L^2)^2) = -gamma u_t (b, t)^2$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$1/2 dif/(dif t) (norm(u_t)_(L^2)^2 + c^2 norm(u_x)_(L^2)^2) = -gamma u_t (b, t)^2 - beta norm(u_t)_(L^2)^2$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$1/2 dif/(dif t) (norm(u_t)_(L^2)^2 + c^2 norm(u_x)_(L^2)^2) = gamma u_t (b, t)^2 - beta norm(u_t)_(L^2)^2$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$1/2 dif/(dif t) (norm(u)_(L^2)^2 + c^2 norm(u_x)_(L^2)^2) = -gamma u_t (b, t)^2 - beta norm(u)_(L^2)^2$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$1/2 dif/(dif t) (norm(u_t)_(L^2)^2 + c^2 norm(u_x)_(L^2)^2) = -gamma u_x (b, t)^2 - beta norm(u_t)_(L^2)^2$.

#expl_page(include "../explanations/sc_exam_04.typ")
#formulae_page(include "../formulae/sc_exam_04.typ")
#steps_page(include "../solution_steps/sc_exam_04.typ")
#prereq_page(include "../prerequisites/sc_exam_04.typ")
