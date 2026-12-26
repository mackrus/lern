#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

The resistance of a very pure (intrinsic) germanium sample was measured as a function of temperature:

#align(center, table(
  columns: 8,
  align: center,
  inset: 6pt,
  [$T thin ("K")$], [$310$], [$321$], [$339$], [$360$], [$383$], [$405$], [$434$],
  [$R thin (Omega)$], [$13.5$], [$9.10$], [$4.95$], [$2.41$], [$1.22$], [$0.74$], [$0.37$],
))

Assuming the carrier mobilities follow $mu prop T^(-3/2)$ in this temperature range, use these data to determine the energy gap $E_g$ of germanium.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$0.34 thin "eV"$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$0.67 thin "eV"$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$1.12 thin "eV"$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$1.35 thin "eV"$

#expl_page(include "../explanations/ssp_exam_40.typ")
#formulae_page(include "../formulae/ssp_exam_40.typ")
#steps_page(include "../solution_steps/ssp_exam_40.typ")
#prereq_page(include "../prerequisites/ssp_exam_40.typ")
