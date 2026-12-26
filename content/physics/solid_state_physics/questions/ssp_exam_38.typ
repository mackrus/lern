#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

The heat capacity of copper ($"Cu"$, $1$ valence electron per atom) was measured at low temperatures with the following results:

#align(center, table(
  columns: 5,
  align: center,
  inset: 7pt,
  [$T thin ("K")$], [$2$], [$3$], [$4$], [$6$],
  [$C_V thin ("J kmol"^(-1) "K"^(-1))$], [$1.78$], [$3.39$], [$5.86$], [$14.58$],
))

Determine the Fermi energy $E_F$ and the Debye temperature $Theta_D$ from these data.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$E_F approx 5.08 thin "eV"$, $Theta_D approx 343 thin "K"$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$E_F approx 7.00 thin "eV"$, $Theta_D approx 234 thin "K"$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$E_F approx 2.54 thin "eV"$, $Theta_D approx 343 thin "K"$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$E_F approx 5.08 thin "eV"$, $Theta_D approx 172 thin "K"$

#expl_page(include "../explanations/ssp_exam_38.typ")
#formulae_page(include "../formulae/ssp_exam_38.typ")
#steps_page(include "../solution_steps/ssp_exam_38.typ")
#prereq_page(include "../prerequisites/ssp_exam_38.typ")
