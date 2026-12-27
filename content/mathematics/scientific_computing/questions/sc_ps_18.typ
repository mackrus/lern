#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider the 1D scalar conservation law $u_t + F(u)_x = 0$ on $(0, L)$. Which statement is correct?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
For nonlinear $F(u)$, characteristics never intersect because $F'(u)$ is constant along each curve.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The equation is linear iff $F(u) = a u + b$; when $F(u)$ is nonlinear, shocks can form even from smooth initial data, and $x = 0$ is an inflow boundary whenever $F'(u) > 0$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The equation is linear only when $F(u) = a u^2$; shocks can only form if the initial data is already discontinuous.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Boundary conditions must always be prescribed at both $x = 0$ and $x = L$, regardless of the sign of $F'(u)$.

#expl_page(include "../explanations/sc_ps_18.typ")
#formulae_page(include "../formulae/sc_ps_18.typ")
#steps_page(include "../solution_steps/sc_ps_18.typ")
#prereq_page(include "../prerequisites/sc_ps_18.typ")
