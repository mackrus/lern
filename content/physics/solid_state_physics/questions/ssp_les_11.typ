#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

The diamond structure is an fcc lattice with a two-atom basis at $(0, 0, 0)$ and $(1 / 4, 1 / 4, 1 / 4)$. Which reflections are allowed and which are systematically absent?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Allowed only when $h, k, l$ are all odd or all even with $h + k + l = 4 n$ (e.g. $(200)$ is forbidden, $(220)$ and $(111)$ are allowed).

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Allowed for all $h, k, l$ with $h + k + l$ even (same as bcc).

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Allowed only when $h, k, l$ are all odd.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Allowed whenever $h + k + l = 4 n + 2$ (e.g. $(200)$ is allowed and $(220)$ is forbidden).

#expl_page(include "../explanations/ssp_les_11.typ")
#formulae_page(include "../formulae/ssp_les_11.typ")
#steps_page(include "../solution_steps/ssp_les_11.typ")
#prereq_page(include "../prerequisites/ssp_les_11.typ")
