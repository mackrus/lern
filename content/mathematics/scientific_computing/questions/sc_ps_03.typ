#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

For a sufficiently smooth function $u(x)$, what is the Taylor expansion of the centered first difference $(u(x_(j+1)) - u(x_(j-1))) / (2 h)$ about $x_j$ (where $x_(j plus.minus 1) = x_j plus.minus h$)?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$u'(x_j) + h/2 u''(x_j) + cal(O)(h^2)$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$u'(x_j) - h^2/12 u^((3))(x_j) + cal(O)(h^4)$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$u'(x_j) + h^2/6 u^((3))(x_j) + cal(O)(h^4)$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$u'(x_j) + h^2/3 u^((3))(x_j) + cal(O)(h^4)$

#expl_page(include "../explanations/sc_ps_03.typ")
#formulae_page(include "../formulae/sc_ps_03.typ")
#steps_page(include "../solution_steps/sc_ps_03.typ")
#prereq_page(include "../prerequisites/sc_ps_03.typ")
