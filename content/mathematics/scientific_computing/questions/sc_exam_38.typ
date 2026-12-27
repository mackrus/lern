#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider the conservative finite volume scheme on a uniform periodic mesh:
$ overline(u)_j^(n+1) = overline(u)_j^n - (Delta t)/h (hat(F)_(j+1/2)^n - hat(F)_(j-1/2)^n), $
with total discrete mass $M^n = h sum_(j=1)^N overline(u)_j^n$. Which statement is correct?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The total mass is conserved only when the Roe numerical flux is used.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The total mass is conserved only when the numerical flux is monotone.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The total mass is conserved provided that the CFL condition is satisfied.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The total mass is conserved independently of the choice of numerical flux and time-step size, provided that the same numerical flux is used by the two cells sharing an interface.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The total mass is conserved only for linear flux functions.

#expl_page(include "../explanations/sc_exam_38.typ")
#formulae_page(include "../formulae/sc_exam_38.typ")
#steps_page(include "../solution_steps/sc_exam_38.typ")
#prereq_page(include "../prerequisites/sc_exam_38.typ")
