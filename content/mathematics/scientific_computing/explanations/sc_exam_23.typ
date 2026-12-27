#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Rearranging the scheme gives
$ (1 + 2 mu_1 + 2 mu_2) u_(i,j)^(n+1) = u_(i,j)^n + mu_1 (u_(i+1,j)^(n+1) + u_(i-1,j)^(n+1)) + mu_2 (u_(i,j+1)^(n+1) + u_(i,j-1)^(n+1)). $
For all $mu_1, mu_2 > 0$, every coefficient on both sides is strictly positive, and the right-hand coefficients sum exactly to $1 + 2 mu_1 + 2 mu_2$. Equivalently, the system matrix is strictly diagonally dominant with positive diagonal and non-positive off-diagonals (an M-matrix). Hence the discrete maximum principle holds unconditionally.
