#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

The voltage drop $U$ across an intrinsic $"InSb"$ sample at constant current was measured as a function of temperature:

#align(center, table(
  columns: 8,
  align: center,
  inset: 6pt,
  [$T thin ("K")$], [$237.7$], [$245.5$], [$255.5$], [$268.1$], [$275.7$], [$283.7$], [$290.6$],
  [$U thin ("mV")$], [$6.817$], [$5.862$], [$4.821$], [$3.827$], [$3.358$], [$2.91$], [$2.61$],
))

Assuming carrier mobilities scale as $mu prop T^(-3/2)$ in this range, determine the band gap $E_g$ of $"InSb"$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$0.11 thin "eV"$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$0.22 thin "eV"$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$0.44 thin "eV"$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$0.67 thin "eV"$

#expl_page(include "../explanations/ssp_les_32.typ")
#formulae_page(include "../formulae/ssp_les_32.typ")
#steps_page(include "../solution_steps/ssp_les_32.typ")
#prereq_page(include "../prerequisites/ssp_les_32.typ")
