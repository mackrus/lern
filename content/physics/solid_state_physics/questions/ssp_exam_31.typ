#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

A phase of lead oxide ($"PbO"$) crystallizes in a tetragonal structure. An X-ray diffraction experiment using $"Cu" K alpha$ radiation ($lambda = 1.54 thin "Å"$) produced the four strongest peaks shown below:

#align(center, table(
  columns: 5,
  align: center,
  inset: 7pt,
  [Miller indices $h k l$], [$101$], [$110$], [$112$], [$211$],
  [Bragg angle $theta thin (degree)$], [$14.32$], [$15.91$], [$24.30$], [$27.38$],
))

Determine the two tetragonal lattice parameters $a$ and $c$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$a = 3.51 thin "Å"$, $c = 4.52 thin "Å"$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$a = 3.97 thin "Å"$, $c = 5.02 thin "Å"$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$a = 4.52 thin "Å"$, $c = 3.97 thin "Å"$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$a = 5.02 thin "Å"$, $c = 3.97 thin "Å"$

#expl_page(include "../explanations/ssp_exam_31.typ")
#formulae_page(include "../formulae/ssp_exam_31.typ")
#steps_page(include "../solution_steps/ssp_exam_31.typ")
#prereq_page(include "../prerequisites/ssp_exam_31.typ")
