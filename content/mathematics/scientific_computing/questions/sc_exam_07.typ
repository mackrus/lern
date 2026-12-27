#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider $u_t - kappa u_(x x) - c u_(x x x) = 0$ on $(0, b)$ with real constants $kappa > 0$ and $c > 0$. Test four homogeneous boundary condition sets ($theta_1, theta_2, theta_3, theta_4 in RR$):
- Set 1: $u(0) = 0, quad u(b) = 0, quad u_x (0) = theta_1 u(0)$.
- Set 2: $u(0) = 0, quad u(b) = 0, quad u_x (b) = theta_2 u(b)$.
- Set 3: $u_(x x) (0) = 0, quad u(b) = 0, quad kappa u(0) = theta_3 u_x (0)$.
- Set 4: $u(0) = 0, quad u_(x x) (b) = 0, quad kappa u(b) = theta_4 u_x (b)$.
Which statement identifies when the boundary term $B$ in the energy identity is non-positive for all admissible functions?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Set 1: $theta_1 = 0$; Set 2: $theta_2 = 0$; Set 3: $theta_3 >= c / 2$; Set 4: $theta_4 <= c / 2$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Set 1: $theta_1 in RR$; Set 2: no admissible $theta_2$; Set 3: $theta_3 <= c / 2$; Set 4: no admissible $theta_4$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Set 1: $theta_1 >= 0$; Set 2: $theta_2 <= 0$; Set 3: $theta_3 >= kappa / 2$; Set 4: $theta_4 <= kappa / 2$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Set 1: $theta_1 in RR$; Set 2: no admissible $theta_2$; Set 3: $theta_3 >= c / 2$; Set 4: no admissible $theta_4$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Set 1: no admissible $theta_1$; Set 2: $theta_2 in RR$; Set 3: no admissible $theta_3$; Set 4: $theta_4 <= c / 2$.

#expl_page(include "../explanations/sc_exam_07.typ")
#formulae_page(include "../formulae/sc_exam_07.typ")
#steps_page(include "../solution_steps/sc_exam_07.typ")
#prereq_page(include "../prerequisites/sc_exam_07.typ")
