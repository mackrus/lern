#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider the 2D heat equation $u_t = kappa (u_(x x) + u_(y y))$ on $(0, 1)^2$ with $h_1 = h_2 = h = 0.25$, $kappa = 1/2$, $Delta t = 0.125$, Dirichlet BCs on top/bottom/right, and homogeneous Neumann BC $-u_x (0, y, t) = 0$ on the left boundary. Applying Backward Euler in time and centered ghost-point elimination at $x = 0$, what is the discrete equation at a left-boundary node $(0, y_j)$ ($j = 1, 2, 3$)?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$3 u_(0,j)^(n+1) - 2 u_(1,j)^(n+1) - u_(0,j+1)^(n+1) - u_(0,j-1)^(n+1) = u_(0,j)^n$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$5 u_(0,j)^(n+1) - 2 u_(1,j)^(n+1) - u_(0,j+1)^(n+1) - u_(0,j-1)^(n+1) = u_(0,j)^n$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$4 u_(0,j)^(n+1) - u_(1,j)^(n+1) - u_(0,j+1)^(n+1) - u_(0,j-1)^(n+1) = u_(0,j)^n$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$5 u_(0,j)^(n+1) - u_(1,j)^(n+1) - u_(0,j+1)^(n+1) - u_(0,j-1)^(n+1) = u_(0,j)^n$

#expl_page(include "../explanations/sc_ps_06.typ")
#formulae_page(include "../formulae/sc_ps_06.typ")
#steps_page(include "../solution_steps/sc_ps_06.typ")
#prereq_page(include "../prerequisites/sc_ps_06.typ")
