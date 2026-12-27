#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

For the same copper wire ($n = 8.59 times 10^(28) thin "m"^(-3)$, Fermi velocity $v_F = 1.57 times 10^6 thin "m/s"$), the resistivity drops from $rho = 1.7 times 10^(-8) thin Omega thin "m"$ at $300 thin "K"$ to $rho = 0.20 times 10^(-8) thin Omega thin "m"$ at $77 thin "K"$. What are the mean free paths $l$ at $300 thin "K"$ and $77 thin "K"$, and why does the drift velocity stay constant for the same current $I$?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$l(300 thin "K") approx 39 thin "nm"$, $l(77 thin "K") approx 330 thin "nm"$; $v_d$ stays constant because $j = n e v_d$ depends only on $I$ and $n$, while $tau$ and $l$ grow as phonon scattering freezes out.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$l(300 thin "K") approx 330 thin "nm"$, $l(77 thin "K") approx 39 thin "nm"$; $v_d$ stays constant because resistivity is independent of $T$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$l(300 thin "K") approx 0.39 thin "nm"$, $l(77 thin "K") approx 3.3 thin "nm"$; $v_d$ decreases by a factor of $8.5$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$l(300 thin "K") approx 39 thin "nm"$, $l(77 thin "K") approx 39 thin "nm"$; impurities dominate at both temperatures.

#expl_page(include "../explanations/ssp_les_30.typ")
#formulae_page(include "../formulae/ssp_les_30.typ")
#steps_page(include "../solution_steps/ssp_les_30.typ")
#prereq_page(include "../prerequisites/ssp_les_30.typ")
