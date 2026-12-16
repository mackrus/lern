#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

A germanium bar of thickness $t = 1.0 thin "mm"$, width $w = 10 thin "mm"$, and contact length $l = 20 thin "mm"$ carries current $I = 20 thin "mA"$ in a perpendicular magnetic field $B = 250 thin "mT"$. The measured Hall voltage is $U_H = -4.0 thin "mV"$. Given $e = 1.602 times 10^(-19) thin "C"$, what are the carrier type, Hall coefficient $R_H$, and majority-carrier concentration $n$?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
p-type, $R_H = +8.0 times 10^(-4) thin "m"^3 / "C"$, $n = 7.8 times 10^(21) thin "m"^(-3)$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
n-type, $R_H = -8.0 times 10^(-4) thin "m"^3 / "C"$, $n = 7.8 times 10^(21) thin "m"^(-3)$ ($7.8 times 10^(15) thin "cm"^(-3)$)

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
n-type, $R_H = -8.0 times 10^(-1) thin "m"^3 / "C"$, $n = 7.8 times 10^(18) thin "m"^(-3)$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
n-type, $R_H = -2.0 times 10^(-4) thin "m"^3 / "C"$, $n = 3.1 times 10^(22) thin "m"^(-3)$

#expl_page(include "../explanations/ssp_13.typ")
#formulae_page(include "../formulae/ssp_13.typ")
#steps_page(include "../solution_steps/ssp_13.typ")
#prereq_page(include "../prerequisites/ssp_13.typ")
