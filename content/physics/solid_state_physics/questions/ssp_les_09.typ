#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

For any real-space Bravais lattice with primitive vectors $bold(a)_1, bold(a)_2, bold(a)_3$ and reciprocal basis $bold(b)_i = (2 pi) (bold(a)_j times bold(a)_k) / (bold(a)_1 dot (bold(a)_2 times bold(a)_3))$, which two statements are BOTH true?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The reciprocal of an fcc lattice is sc, and a lattice-periodic function contains wave vectors $bold(k) = bold(G) / 2$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The reciprocal of an fcc lattice is bcc (and the reciprocal of the reciprocal lattice is the original real-space lattice), and a lattice-periodic function $f(bold(r)) = sum_k f_k e^(i bold(k) dot bold(r))$ contains only wave vectors $bold(k) = bold(G)$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The reciprocal of an fcc lattice is bcc, and a lattice-periodic function contains all continuous wave vectors $bold(k)$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The reciprocal of a bcc lattice is bcc, and applying the reciprocal construction twice scales all vectors by $4 pi^2$.

#expl_page(include "../explanations/ssp_les_09.typ")
#formulae_page(include "../formulae/ssp_les_09.typ")
#steps_page(include "../solution_steps/ssp_les_09.typ")
#prereq_page(include "../prerequisites/ssp_les_09.typ")
