#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Let $bold(a), bold(b), bold(c)$ span the conventional cubic cell (side $a$) of an fcc lattice, and take the primitive vectors $bold(a)' = (bold(b) + bold(c)) / 2$, $bold(b)' = (bold(a) + bold(c)) / 2$, $bold(c)' = (bold(a) + bold(b)) / 2$. What are the edge lengths and interaxial angles of this primitive cell?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Length $a / sqrt(2)$, angles $60 degree$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Length $a / 2$, angles $90 degree$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Length $(sqrt(3) / 2) a$, angles $109.5 degree$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Length $a / sqrt(2)$, angles $90 degree$

#expl_page(include "../explanations/ssp_les_06.typ")
#formulae_page(include "../formulae/ssp_les_06.typ")
#steps_page(include "../solution_steps/ssp_les_06.typ")
#prereq_page(include "../prerequisites/ssp_les_06.typ")
