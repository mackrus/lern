#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

For the 1D heat equation $u_t = kappa u_(x x)$ ($kappa > 0$) with homogeneous Dirichlet boundary conditions, which statement follows from the parabolic maximum principle?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The solution must be positive everywhere for $t > 0$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The solution is constant in time.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The maximum of $u(x, t)$ must increase with time.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The solution cannot develop a new maximum larger than both the initial and prescribed boundary values.

#expl_page(include "../explanations/sc_ps_11.typ")
#formulae_page(include "../formulae/sc_ps_11.typ")
#steps_page(include "../solution_steps/sc_ps_11.typ")
#prereq_page(include "../prerequisites/sc_ps_11.typ")
