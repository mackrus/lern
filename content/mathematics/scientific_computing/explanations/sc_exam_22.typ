#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

The amplification factor is
$ rho(xi, eta) = 1 / (1 + 4 mu_1 sin^2 (xi / 2) + 4 mu_2 sin^2 (eta / 2)). $
Because $mu_1, mu_2 > 0$ and $sin^2(dot) >= 0$, the denominator is always $>= 1$, so $0 < rho(xi, eta) <= 1$ for every $(xi, eta)$ and every $Delta t > 0$. Therefore backward Euler is unconditionally Fourier stable.
