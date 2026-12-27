#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Writing $b_k^+ = max(b_k, 0) >= 0$ and $b_k^- = min(b_k, 0) <= 0$, upwinding yields
$ A_P = (4 epsilon)/h^2 + (|b_1| + |b_2|)/h + c > 0, $
$ A_E = -epsilon/h^2 + b_1^-/h < 0, quad A_W = -epsilon/h^2 - b_1^+/h < 0, $
$ A_N = -epsilon/h^2 + b_2^-/h < 0, quad A_S = -epsilon/h^2 - b_2^+/h < 0, $
with $A_P + A_E + A_W + A_N + A_S = c >= 0$. Thus the DMP sign conditions hold for *every* $epsilon > 0$ and $h > 0$ (no spurious oscillations). The trade-off is first-order accuracy (vs second-order for central) and artificial numerical diffusion that smears sharp layers.
