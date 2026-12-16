#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

When tin melts at $T_m = 231.9 degree"C"$, its resistivity $rho$ jumps discontinuously upward. Why is attributing the entire jump solely to a drop in the momentum relaxation time $tau$ only a *simplifying assumption*?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Because the four-terminal method fails once the metal is liquid.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Because in $rho_ell = (m_ell^*) / (n_ell e^2 tau_ell)$, changes in effective mass $m_ell^*$ and carrier density $n_ell$ upon melting may also contribute.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Because liquid tin has long-range periodic order that restores Bloch states.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Because Matthiessen's rule requires $rho_0 = 0$ in the liquid phase.

#expl_page(include "../explanations/ssp_11.typ")
#formulae_page(include "../formulae/ssp_11.typ")
#steps_page(include "../solution_steps/ssp_11.typ")
#prereq_page(include "../prerequisites/ssp_11.typ")
