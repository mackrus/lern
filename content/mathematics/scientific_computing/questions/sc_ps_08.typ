#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Why does standard von Neumann (Fourier) stability analysis not directly prove stability for a finite-domain 2D heat problem with mixed Dirichlet–Neumann boundary conditions?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Because von Neumann analysis only applies to one-dimensional problems.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Because von Neumann analysis only applies to explicit time-stepping schemes.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Because Backward Euler does not have a Fourier amplification factor.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Because von Neumann analysis assumes an infinite or periodic spatial grid, whereas mixed Dirichlet–Neumann boundaries break periodicity and couple Fourier modes.

#expl_page(include "../explanations/sc_ps_08.typ")
#formulae_page(include "../formulae/sc_ps_08.typ")
#steps_page(include "../solution_steps/sc_ps_08.typ")
#prereq_page(include "../prerequisites/sc_ps_08.typ")
