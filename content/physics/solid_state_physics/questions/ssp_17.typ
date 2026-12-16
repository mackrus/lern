#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

In a Hall-effect measurement on germanium, the band gap $E_g$ extracted from $ln(n thin T^(-3/2))$ versus $1 / T$ typically comes out a few percent *lower* than the accepted room-temperature value ($0.66$–$0.67 thin "eV"$). Which pair of effects explains this systematic shortfall?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Two-carrier cancellation in $R_H$ (making $|R_H|$ drop faster than $1 / n_i$) and the Varshni effect ($E_g$ decreases with increasing $T$).

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Sample thickness uncertainty $Delta t$ and contact resistance in the voltage leads.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Carrier freeze-out at high temperature and ionised-impurity scattering.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Magnetic field drift and the Hall scattering factor $r_H$ diverging as $T -> 500 thin "K"$.

#expl_page(include "../explanations/ssp_17.typ")
#formulae_page(include "../formulae/ssp_17.typ")
#steps_page(include "../solution_steps/ssp_17.typ")
#prereq_page(include "../prerequisites/ssp_17.typ")
