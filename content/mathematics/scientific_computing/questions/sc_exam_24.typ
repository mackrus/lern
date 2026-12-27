#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

The 2D advection–diffusion–reaction equation $u_t + a u_x + b u_y = kappa (u_(x x) + u_(y y)) - gamma u$ ($kappa > 0, gamma >= 0$) is discretized with forward Euler in time and second-order central differences in space on a grid with spacings $h_1, h_2$. Define $nu_1 = a Delta t / h_1$, $nu_2 = b Delta t / h_2$, $mu_1 = kappa Delta t / h_1^2$, $mu_2 = kappa Delta t / h_2^2$, and $r = gamma Delta t$.

For $a = 2$, $b = -1$, $kappa = 0.01$, $gamma = 4$, and $h_1 = h_2 = 0.01$, what is the largest time step $Delta t$ for which all update coefficients are nonnegative?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$Delta t <= 1 / 400$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$Delta t <= 1 / 204$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$Delta t <= 1 / 500$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$Delta t <= 1 / 404$

#expl_page(include "../explanations/sc_exam_24.typ")
#formulae_page(include "../formulae/sc_exam_24.typ")
#steps_page(include "../solution_steps/sc_exam_24.typ")
#prereq_page(include "../prerequisites/sc_exam_24.typ")
