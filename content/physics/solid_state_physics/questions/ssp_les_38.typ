#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Low-temperature volumetric heat capacity measurements on calcium (fcc, $a = 5.58 thin "Å"$, divalent with $Z = 2$ valence electrons per atom) yielded:

#align(center, table(
  columns: 7,
  align: center,
  inset: 6pt,
  [$T thin ("K")$], [$1.02$], [$1.53$], [$2.02$], [$2.54$], [$3.10$], [$4.23$],
  [$C_V thin ("J m"^(-3) "K"^(-1))$], [$121.9$], [$189.2$], [$271.3$], [$377.8$], [$520.9$], [$924.5$],
))

Determine the maximum (Debye) phonon angular frequency $omega_D$ and the Fermi energy $E_F$ of calcium.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$omega_D approx 3.0 times 10^(13) thin "rad/s"$, $E_F approx 2.44 thin "eV"$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$omega_D approx 1.5 times 10^(13) thin "rad/s"$, $E_F approx 4.88 thin "eV"$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$omega_D approx 6.1 times 10^(13) thin "rad/s"$, $E_F approx 2.44 thin "eV"$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$omega_D approx 3.0 times 10^(13) thin "rad/s"$, $E_F approx 1.22 thin "eV"$

#expl_page(include "../explanations/ssp_les_38.typ")
#formulae_page(include "../formulae/ssp_les_38.typ")
#steps_page(include "../solution_steps/ssp_les_38.typ")
#prereq_page(include "../prerequisites/ssp_les_38.typ")
