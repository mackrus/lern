#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Collecting terms in the forward Euler central-difference update yields
$ u_(i,j)^(n+1) = (1 - 2 mu_1 - 2 mu_2 - r) u_(i,j)^n + (mu_1 - nu_1 / 2) u_(i+1,j)^n + (mu_1 + nu_1 / 2) u_(i-1,j)^n + (mu_2 - nu_2 / 2) u_(i,j+1)^n + (mu_2 + nu_2 / 2) u_(i,j-1)^n. $
Nonnegativity requires:
1. Neighbor coefficients: $|nu_1| <= 2 mu_1$ and $|nu_2| <= 2 mu_2$, i.e. $h_1 <= 2 kappa / |a| = 0.01$ and $h_2 <= 2 kappa / |b| = 0.02$. Both hold with $h_1 = h_2 = 0.01$.
2. Center coefficient: $1 - 2 mu_1 - 2 mu_2 - r >= 0$, giving
$ Delta t <= 1 / (2 kappa (h_1^(-2) + h_2^(-2)) + gamma). $

Substituting $kappa = 0.01$, $h_1 = h_2 = 0.01$, $gamma = 4$:
$ mu_1 = mu_2 = 100 Delta t, quad r = 4 Delta t arrow.r 1 - 404 Delta t >= 0 arrow.r Delta t <= 1 / 404. $
When all coefficients are nonnegative, they sum to $1 - r$, giving $norm(bold(u)^(n+1))_infinity <= (1 - r) norm(bold(u)^n)_infinity$.
