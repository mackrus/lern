#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Why does the resistivity of solid crystalline tin increase approximately *linearly* with temperature between $20 degree"C"$ and $150 degree"C"$ (given the Debye temperature $Theta_D approx 200 thin "K"$)?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Because $T << Theta_D$, where small-angle phonon scattering dominates and gives $rho_"ph" prop T^5$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Because $T > Theta_D$, where phonon occupation scales as $n(omega) approx (k_B T) / (planck omega) prop T$, so $1 / tau_"ph" prop T$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Because the conduction electron density $n$ decreases linearly with $T$ due to thermal expansion.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Because static impurity scattering $rho_0$ increases linearly with temperature.

#expl_page(include "../explanations/ssp_10.typ")
#formulae_page(include "../formulae/ssp_10.typ")
#steps_page(include "../solution_steps/ssp_10.typ")
#prereq_page(include "../prerequisites/ssp_10.typ")
