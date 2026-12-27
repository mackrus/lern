#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Substituting $u_j^n = rho^n e^(i j xi)$ gives
$ rho(xi) = 1/2 (1 + nu) e^(-i xi) + 1/2 (1 - nu) e^(i xi) = cos xi - i nu sin xi. $
Taking the squared modulus and using $cos^2 xi = 1 - sin^2 xi$:
$ |rho(xi)|^2 = cos^2 xi + nu^2 sin^2 xi = 1 - (1 - nu^2) sin^2 xi. $
For $|nu| <= 1$, $1 - nu^2 >= 0$, so $|rho(xi)|^2 <= 1$ for all $xi$ (the scheme is von Neumann stable under the CFL condition $|nu| <= 1$, and is also a convex combination / monotone).
