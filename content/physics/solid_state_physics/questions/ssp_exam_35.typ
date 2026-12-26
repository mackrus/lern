#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

The experimentally determined heat capacity as a function of temperature for samples of potassium ($"K"$, a metal) and potassium chloride ($"KCl"$, an ionic insulator) are tabulated below:

#align(center, table(
  columns: 8,
  align: center,
  inset: 6pt,
  [$T thin ("K")$], [$1.51$], [$1.68$], [$2.20$], [$2.95$], [$3.39$], [$3.65$], [$4.01$],
  [A: $C_V thin ("J kmol"^(-1) "K"^(-1))$], [$0.943$], [$1.33$], [$3.09$], [$7.62$], [$11.64$], [$14.57$], [$19.38$],
  [B: $C_V thin ("J kmol"^(-1) "K"^(-1))$], [$12.0$], [$15.6$], [$32.0$], [$72.2$], [$107.3$], [$132.5$], [$174.0$],
))

Which measurement series (A or B) corresponds to potassium ($"K"$) and which to $"KCl"$?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
A is $"K"$ (metal) and B is $"KCl"$ (insulator), because $"K"$ has the smaller heat capacity.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
A is $"KCl"$ (insulator, $C_V / T$ extrapolates to $0$) and B is $"K"$ (metal, $C_V / T$ has a positive $y$-intercept $gamma > 0$).

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Both A and B are metals, distinguished only by their Debye temperatures.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
A is $"KCl"$ because $C_V / T^3$ decreases with increasing $T$, while B is $"K"$ because $C_V / T^3$ increases with $T$.

#expl_page(include "../explanations/ssp_exam_35.typ")
#formulae_page(include "../formulae/ssp_exam_35.typ")
#steps_page(include "../solution_steps/ssp_exam_35.typ")
#prereq_page(include "../prerequisites/ssp_exam_35.typ")
