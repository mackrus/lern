#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

When X-rays diffract from a finite crystallite of average linear dimension $D$ instead of an infinite periodic lattice, how do the Bragg peaks change, and how is $D$ estimated from the diffraction pattern?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The peaks shift to much higher angles with zero broadening; $D$ is read from the peak position.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The sharp delta-function Bragg peaks broaden to an angular width $Delta(2 theta) approx (K lambda) / (D cos theta)$ (Scherrer equation), because the finite lattice sum produces a broadened interference function.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The peaks split into doublets separated by $D / lambda$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The peaks vanish completely whenever $D < 1 thin "mm"$.

#expl_page(include "../explanations/ssp_les_14.typ")
#formulae_page(include "../formulae/ssp_les_14.typ")
#steps_page(include "../solution_steps/ssp_les_14.typ")
#prereq_page(include "../prerequisites/ssp_les_14.typ")
