#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

How does the potential energy $V(x)$ experienced by a conduction electron in a 1D crystal of lattice constant $a$ compare between the *free-electron model* and the *nearly-free-electron model*?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Free-electron: constant flat potential $V(x) = V_0$; Nearly-free-electron: weak periodic potential with attractive wells centred at the ion-core positions ($x = n a$) and maxima midway between ions.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Free-electron: infinitely deep square wells at each ion; Nearly-free-electron: flat constant potential.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Free-electron: repulsive barriers at the ions; Nearly-free-electron: linearly increasing potential $V(x) = F x$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Both models use identical constant potentials and differ only in electron mass.

#expl_page(include "../explanations/ssp_les_23.typ")
#formulae_page(include "../formulae/ssp_les_23.typ")
#steps_page(include "../solution_steps/ssp_les_23.typ")
#prereq_page(include "../prerequisites/ssp_les_23.typ")
