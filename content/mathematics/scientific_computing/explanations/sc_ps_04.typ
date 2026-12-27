#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Collecting the five-point central-difference stencil $A_P u_P + A_E u_E + A_W u_W + A_N u_N + A_S u_S = f_P$ gives
$ A_P = (4 epsilon)/h^2 + c > 0, quad A_E = -epsilon/h^2 + b_1/(2 h), quad A_W = -epsilon/h^2 - b_1/(2 h), $
$ A_N = -epsilon/h^2 + b_2/(2 h), quad A_S = -epsilon/h^2 - b_2/(2 h). $
The off-diagonal entries are all $<= 0$ iff $|b_1|/(2 h) <= epsilon/h^2$ and $|b_2|/(2 h) <= epsilon/h^2$, i.e. $h max{|b_1|, |b_2|} <= 2 epsilon$. Under this condition $A_P = |A_E| + |A_W| + |A_N| + |A_S| + c >= sum_("nb") |A_("nb")|$, guaranteeing weak diagonal dominance and the discrete maximum principle.
