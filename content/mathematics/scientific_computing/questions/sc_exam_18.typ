#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider a finite difference approximation of a well-posed linear initial-value problem. Which statement is correct according to the Lax equivalence theorem?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Consistency is sufficient to guarantee convergence, regardless of the stability of the scheme.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Stability is sufficient to guarantee convergence, regardless of the consistency of the scheme.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
A consistent finite difference scheme is convergent if and only if it is stable.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
A consistent and stable finite difference scheme is convergent only if its local truncation error is at least second order.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
A consistent but unstable finite difference scheme can always be made convergent by sufficiently refining the spatial and temporal grids.

#expl_page(include "../explanations/sc_exam_18.typ")
#formulae_page(include "../formulae/sc_exam_18.typ")
#steps_page(include "../solution_steps/sc_exam_18.typ")
#prereq_page(include "../prerequisites/sc_exam_18.typ")
