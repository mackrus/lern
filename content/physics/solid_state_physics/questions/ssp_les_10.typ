#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Viewing an fcc crystal as four interpenetrating simple cubic (sc) lattices, why does the $(001)$ reflection vanish in fcc while the $(111)$ reflection is stronger than in sc?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
For $(001)$, adjacent sc sublattices differ in path length by $lambda / 2$ (phase $pi$), cancelling completely; for $(111)$, all four sublattices scatter in phase ($S = 4 f$), giving $16$ times the intensity of a single sc lattice.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
For $(001)$, all four sublattices scatter in phase; for $(111)$, they cancel pairwise.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Both $(001)$ and $(111)$ vanish because fcc contains 4 atoms per cell.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$(001)$ vanishes due to thermal vibrations (Debye–Waller factor), while $(111)$ is strengthened by the Lorentz factor.

#expl_page(include "../explanations/ssp_les_10.typ")
#formulae_page(include "../formulae/ssp_les_10.typ")
#steps_page(include "../solution_steps/ssp_les_10.typ")
#prereq_page(include "../prerequisites/ssp_les_10.typ")
