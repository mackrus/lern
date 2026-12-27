#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

The 2D amplification factor is
$ rho(xi, eta) = 1 - 4 mu_1 sin^2 (xi / 2) - 4 mu_2 sin^2 (eta / 2). $
The worst-case mode is $(xi, eta) = (pi, pi)$, where both $sin^2$ terms equal $1$: $rho(pi, pi) = 1 - 4(mu_1 + mu_2) >= -1$, which yields $mu_1 + mu_2 <= 1/2$. (For $h_1 = h_2 = h$, this gives $Delta t <= h^2 / (4 kappa)$, twice as restrictive as 1D.)
