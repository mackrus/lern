#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

From the same tabulated low-temperature heat capacity data for $"KCl"$ (A) and $"K"$ (B):

#align(center, table(
  columns: 8,
  align: center,
  inset: 6pt,
  [$T thin ("K")$], [$1.51$], [$1.68$], [$2.20$], [$2.95$], [$3.39$], [$3.65$], [$4.01$],
  [A: $C_V thin ("J kmol"^(-1) "K"^(-1))$], [$0.943$], [$1.33$], [$3.09$], [$7.62$], [$11.64$], [$14.57$], [$19.38$],
  [B: $C_V thin ("J kmol"^(-1) "K"^(-1))$], [$12.0$], [$15.6$], [$32.0$], [$72.2$], [$107.3$], [$132.5$], [$174.0$],
))

Determine the Debye temperature $Theta_D$ of both substances. _(Note the units: $"J kmol"^(-1) "K"^(-1)$, and remember $"KCl"$ has $2$ ions per formula unit.)_

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$Theta_D ("KCl") approx 185 thin "K"$, $Theta_D ("K") approx 115 thin "K"$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$Theta_D ("KCl") approx 234 thin "K"$, $Theta_D ("K") approx 91 thin "K"$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$Theta_D ("KCl") approx 91 thin "K"$, $Theta_D ("K") approx 234 thin "K"$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$Theta_D ("KCl") approx 343 thin "K"$, $Theta_D ("K") approx 165 thin "K"$

#expl_page(include "../explanations/ssp_exam_36.typ")
#formulae_page(include "../formulae/ssp_exam_36.typ")
#steps_page(include "../solution_steps/ssp_exam_36.typ")
#prereq_page(include "../prerequisites/ssp_exam_36.typ")
