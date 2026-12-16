#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

In a Hall-effect experiment on germanium, the fractional uncertainties of the measured quantities are $(Delta U_H) / U_H = 1.0%$, $(Delta I) / I = 0.5%$, $(Delta B) / B = 2.0%$, and $(Delta t) / t = 5.0%$. Assuming independent random uncertainties, what is the combined fractional uncertainty $(Delta R_H) / R_H$, and which source dominates?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$8.5%$, dominated by $B$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$5.5%$, dominated by the sample thickness $t$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$5.0%$, because smaller uncertainties are discarded

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$2.9%$, dominated by the Hall voltage $U_H$

#expl_page(include "../explanations/ssp_18.typ")
#formulae_page(include "../formulae/ssp_18.typ")
#steps_page(include "../solution_steps/ssp_18.typ")
#prereq_page(include "../prerequisites/ssp_18.typ")
