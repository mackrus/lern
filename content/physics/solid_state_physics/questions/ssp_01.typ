#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

A powder diffractogram of an unknown cubic metal taken with Mo $K alpha_1$ radiation ($lambda = 0.7093 thin "Å"$) shows its first four peaks at:

#align(center, table(
  columns: 3,
  align: center,
  inset: 8pt,
  [*Peak*], [$2 theta thin (degree)$], [$sin^2 theta$],
  [1], [$20.16$], [$0.03063$],
  [2], [$28.66$], [$0.06125$],
  [3], [$35.29$], [$0.09188$],
  [4], [$40.97$], [$0.12250$],
))

Using the $sin^2 theta$ ratios and cubic selection rules, what is the most likely Bravais lattice and the Miller indices of Peak 1? _(Assume Peak 5 appears at $N = 10$, while no peak appears at $N = 7$.)_

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Simple cubic (sc), Peak 1 = $(100)$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Body-centred cubic (bcc), Peak 1 = $(110)$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Face-centred cubic (fcc), Peak 1 = $(111)$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Face-centred cubic (fcc), Peak 1 = $(200)$

#expl_page(include "../explanations/ssp_01.typ")
#formulae_page(include "../formulae/ssp_01.typ")
#steps_page(include "../solution_steps/ssp_01.typ")
#prereq_page(include "../prerequisites/ssp_01.typ")
