#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider free electrons in a 1D box of length $L$ with periodic boundary conditions ($k = (2 pi n_x) / L$, $E = (planck^2 k^2) / (2 m_e)$). Including spin degeneracy ($2$), what is the density of states $D(E)$ as a function of energy $E$?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$D(E) = (L / pi) (sqrt(2 m_e) / planck) E^(-1/2)$ (diverges as $E arrow.r 0$, unlike 3D where $D(E) prop E^(1/2)$)

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$D(E) = (L / (2 pi)) (2 m_e / planck^2) = "const"$ (same as 2D)

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$D(E) = (L / pi) (sqrt(2 m_e) / planck) E^(1/2)$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$D(E) = (L / (2 pi)) (sqrt(2 m_e) / planck) E^(-1/2)$ (forgetting spin degeneracy)

#expl_page(include "../explanations/ssp_les_25.typ")
#formulae_page(include "../formulae/ssp_les_25.typ")
#steps_page(include "../solution_steps/ssp_les_25.typ")
#prereq_page(include "../prerequisites/ssp_les_25.typ")
