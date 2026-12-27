#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider the steady 2D diffusion–advection–reaction problem $-epsilon nabla^2 u + bold(b) dot nabla u + c u = f$ on $(0, 1)^2$ with Dirichlet BCs, $epsilon > 0$, $c >= 0$, and constant $bold(b) = (b_1, b_2)$. Approximating on a uniform grid of spacing $h$ using standard second-order central differences gives what sufficient condition on $h$ for the discrete maximum principle?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$h max{|b_1|, |b_2|} <= epsilon$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$h (|b_1| + |b_2|) <= 2 epsilon$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$h^2 max{|b_1|, |b_2|} <= 2 epsilon$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$h max{|b_1|, |b_2|} <= 2 epsilon$

#expl_page(include "../explanations/sc_ps_04.typ")
#formulae_page(include "../formulae/sc_ps_04.typ")
#steps_page(include "../solution_steps/sc_ps_04.typ")
#prereq_page(include "../prerequisites/sc_ps_04.typ")
