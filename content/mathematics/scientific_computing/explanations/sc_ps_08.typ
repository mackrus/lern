#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Standard von Neumann analysis diagonalizes difference operators using complex exponentials $e^(i(k x_i + l y_j))$, which requires an infinite or periodic domain. Mixed Dirichlet–Neumann boundary conditions destroy translation invariance and periodicity, so von Neumann stability is only a *necessary* interior condition (while the discrete maximum principle or energy/SBP-SAT method provides a rigorous stability proof including boundaries).
