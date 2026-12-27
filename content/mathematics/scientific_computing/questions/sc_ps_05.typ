#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

In the steady 2D advection–diffusion problem $-epsilon nabla^2 u + bold(b) dot nabla u + c u = f$ ($epsilon > 0, c >= 0$), what happens when central differences are replaced by first-order upwind differences for $bold(b) dot nabla u$?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The discrete maximum principle sign conditions hold unconditionally for all $epsilon > 0, h > 0$, at the cost of lower (first-order) accuracy and added numerical diffusion.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The scheme becomes second-order accurate in $h$ and eliminates all numerical diffusion, but requires $h max{|b_1|, |b_2|} <= 2 epsilon$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The off-diagonal coefficients become strictly positive whenever $norm(bold(b))_2 >> epsilon$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The diagonal entry $A_P$ can become negative for large $|b_1|$ or $|b_2|$.

#expl_page(include "../explanations/sc_ps_05.typ")
#formulae_page(include "../formulae/sc_ps_05.typ")
#steps_page(include "../solution_steps/sc_ps_05.typ")
#prereq_page(include "../prerequisites/sc_ps_05.typ")
