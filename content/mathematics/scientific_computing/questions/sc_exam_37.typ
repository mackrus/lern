#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Assume $alpha$ is a constant satisfying $alpha >= |F'(u)|$ for all relevant $u$. In the split form of the Lax–Friedrichs flux,
$ hat(F)^"LF" (u_L, u_R) = (F(u_L) + F(u_R))/2 - alpha/2 (u_R - u_L) = F^+ (u_L) + F^- (u_R), $
what are $F^+ (u)$ and $F^- (u)$, and what signs do their derivatives satisfy?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$F^+ (u) = 1/2 (F(u) + alpha u)$ with $(F^+)' >= 0$, and $F^- (u) = 1/2 (F(u) - alpha u)$ with $(F^-)' <= 0$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$F^+ (u) = 1/2 (F(u) - alpha u)$ with $(F^+)' >= 0$, and $F^- (u) = 1/2 (F(u) + alpha u)$ with $(F^-)' <= 0$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$F^+ (u) = F(u) + alpha u$ with $(F^+)' >= 0$, and $F^- (u) = F(u) - alpha u$ with $(F^-)' <= 0$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$F^+ (u) = 1/2 (F(u) + alpha u)$ with $(F^+)' <= 0$, and $F^- (u) = 1/2 (F(u) - alpha u)$ with $(F^-)' >= 0$.

#expl_page(include "../explanations/sc_exam_37.typ")
#formulae_page(include "../formulae/sc_exam_37.typ")
#steps_page(include "../solution_steps/sc_exam_37.typ")
#prereq_page(include "../prerequisites/sc_exam_37.typ")
