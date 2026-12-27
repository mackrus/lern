#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

For the non-convex cubic flux $F(u) = u^3 / 3 - u$, evaluate the Roe numerical flux $hat(F)^"Roe" (u_L, u_R)$ and the Engquist–Osher numerical flux $hat(F)^"EO" (u_L, u_R)$ at $(u_L, u_R) = (-2, 2)$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$hat(F)^"Roe" (-2, 2) = 2/3, quad hat(F)^"EO" (-2, 2) = -4/3$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$hat(F)^"Roe" (-2, 2) = 0, quad hat(F)^"EO" (-2, 2) = -2$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$hat(F)^"Roe" (-2, 2) = -2/3, quad hat(F)^"EO" (-2, 2) = -2$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$hat(F)^"Roe" (-2, 2) = -2, quad hat(F)^"EO" (-2, 2) = -2/3$.

#expl_page(include "../explanations/sc_exam_35.typ")
#formulae_page(include "../formulae/sc_exam_35.typ")
#steps_page(include "../solution_steps/sc_exam_35.typ")
#prereq_page(include "../prerequisites/sc_exam_35.typ")
