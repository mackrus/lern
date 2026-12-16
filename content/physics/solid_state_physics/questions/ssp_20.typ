#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Why does the Mo $K alpha_1 slash K alpha_2$ doublet ($lambda_1 = 0.7093 thin "Å"$, $lambda_2 = 0.7136 thin "Å"$) become more widely separated in $2 theta$ at *higher* diffraction angles?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Differentiating $2 d sin theta = lambda$ at fixed $d$ gives $Delta(2 theta) = 2 (Delta lambda) / lambda tan theta$, which increases as $theta$ increases.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Differentiating $2 d sin theta = lambda$ at fixed $d$ gives $Delta(2 theta) = 2 (Delta lambda) / lambda cot theta$, which increases as $theta$ increases.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
High-angle planes have larger $d$-spacing, which amplifies $Delta lambda$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The detector slit widens automatically at higher $2 theta$.

#expl_page(include "../explanations/ssp_20.typ")
#formulae_page(include "../formulae/ssp_20.typ")
#steps_page(include "../solution_steps/ssp_20.typ")
#prereq_page(include "../prerequisites/ssp_20.typ")
