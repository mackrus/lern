#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

In the 2D Backward Euler heat problem on $(0, 1)^2$ with $h = 0.25$, $mu = 1$, Dirichlet BCs on three sides, and homogeneous Neumann BC (via centered ghost points) on the left side, how many unknowns are there, is the system matrix $A$ symmetric, and does the scheme satisfy the discrete maximum principle?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$12$ unknowns; $A$ is symmetric; satisfies DMP only for $mu <= 1/2$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$12$ unknowns; $A$ is nonsymmetric; does not satisfy DMP because of the factor $-2$ in the Neumann rows.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$12$ unknowns; $A$ is nonsymmetric; satisfies DMP unconditionally because $A$ is strictly diagonally dominant with positive diagonal and non-positive off-diagonals.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$9$ unknowns; $A$ is symmetric; satisfies DMP unconditionally.

#expl_page(include "../explanations/sc_ps_07.typ")
#formulae_page(include "../formulae/sc_ps_07.typ")
#steps_page(include "../solution_steps/sc_ps_07.typ")
#prereq_page(include "../prerequisites/sc_ps_07.typ")
