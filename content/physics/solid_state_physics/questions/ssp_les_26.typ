#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

The electronic density of states (DOS) of fcc nickel ($"Ni"$, valence configuration $3 d^8 4 s^2$) has a large value $D(E_F) approx 2.8 thin "states / (eV atom)"$ at the Fermi level ($E = 0$). Using this value, estimate the molar electronic heat capacity coefficient $gamma$ and identify the expected total integrated area under the occupied valence DOS up to $E_F$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Area $= 10$ electrons/atom; $gamma approx 6.6 thin "mJ mol"^(-1) "K"^(-2)$ (close to experimental $7.02 thin "mJ mol"^(-1) "K"^(-2)$)

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Area $= 2$ electrons/atom; $gamma approx 0.66 thin "mJ mol"^(-1) "K"^(-2)$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Area $= 28$ electrons/atom; $gamma approx 25.0 thin "mJ mol"^(-1) "K"^(-2)$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Area $= 10$ electrons/atom; $gamma = 0$ because Ni is an insulator

#expl_page(include "../explanations/ssp_les_26.typ")
#formulae_page(include "../formulae/ssp_les_26.typ")
#steps_page(include "../solution_steps/ssp_les_26.typ")
#prereq_page(include "../prerequisites/ssp_les_26.typ")
