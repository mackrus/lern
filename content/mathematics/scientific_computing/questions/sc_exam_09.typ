#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

For the variable-conductivity BVP $-(a(x) u'(x))' = f(x)$ with $a(x) > 0$, why is the conservative flux discretization preferred over expanding to $-a(x) u''(x) - a'(x) u'(x) = f(x)$ and applying central differences to each term separately?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The expanded discretization generally loses matrix symmetry, exact discrete flux balance, and requires differentiating $a(x)$, whereas the flux form preserves SPD structure and conservation.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The expanded discretization is only first-order accurate even when $a(x)$ is smooth, whereas the flux form is fourth-order accurate.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The flux form eliminates the need to solve a linear system, whereas the expanded form yields a dense matrix.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The expanded discretization always produces a singular matrix whenever $a'(x) != 0$.

#expl_page(include "../explanations/sc_exam_09.typ")
#formulae_page(include "../formulae/sc_exam_09.typ")
#steps_page(include "../solution_steps/sc_exam_09.typ")
#prereq_page(include "../prerequisites/sc_exam_09.typ")
