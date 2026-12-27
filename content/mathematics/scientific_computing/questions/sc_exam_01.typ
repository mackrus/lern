#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider the initial-boundary value problem
$ u_t + a u_x = kappa u_(x x), quad x in (0, b), quad t > 0, quad a in RR, quad kappa > 0, $
with $u(x, 0) = u^0 (x)$. Which energy identity holds for real-valued solutions, and which pair of Robin boundary conditions $kappa u_x (0, t) = alpha_0 u(0, t)$, $kappa u_x (b, t) = -alpha_b u(b, t)$ ensures $norm(u(dot, t))_(L^2) <= norm(u^0)_(L^2)$?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$1/2 dif/(dif t) norm(u)_(L^2)^2 = -kappa norm(u_x)_(L^2)^2 + [kappa u u_x - a u^2 / 2]_0^b$, stable if $alpha_0 >= a / 2$ and $alpha_b >= -a / 2$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$1/2 dif/(dif t) norm(u)_(L^2)^2 = -kappa norm(u_x)_(L^2)^2 + [kappa u u_x + a u^2 / 2]_0^b$, stable if $alpha_0 >= -a / 2$ and $alpha_b >= a / 2$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$1/2 dif/(dif t) norm(u)_(L^2)^2 = kappa norm(u_x)_(L^2)^2 + [kappa u u_x - a u^2 / 2]_0^b$, stable if $alpha_0 <= a / 2$ and $alpha_b <= -a / 2$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$1/2 dif/(dif t) norm(u)_(L^2)^2 = -kappa norm(u_x)_(L^2)^2 + [kappa u u_x - a u^2 / 2]_0^b$, stable if $alpha_0 <= a / 2$ and $alpha_b <= -a / 2$.

#expl_page(include "../explanations/sc_exam_01.typ")
#formulae_page(include "../formulae/sc_exam_01.typ")
#steps_page(include "../solution_steps/sc_exam_01.typ")
#prereq_page(include "../prerequisites/sc_exam_01.typ")
