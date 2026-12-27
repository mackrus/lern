#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Substitute the single Fourier mode $u_j^n = rho^n e^(i k x_j)$ (with $xi = k h$) into the scheme:
$ rho^(n+1) e^(i k x_j) = rho^(n-1) e^(i k x_j) + mu rho^n e^(i k x_j) (e^(i xi) - 2 + e^(-i xi)). $
Dividing by $rho^(n-1) e^(i k x_j)$ and using $e^(i xi) - 2 + e^(-i xi) = 2 cos xi - 2 = -4 sin^2 (xi / 2)$:
$ rho^2 = 1 - 4 mu sin^2 (xi / 2) rho arrow.r rho^2 + 4 mu sin^2 (xi / 2) rho - 1 = 0. $
(Notice that the product of the two roots is $-1$, so for any $mu > 0$ and $sin(xi/2) != 0$, one root has $|rho| > 1$ — the leapfrog scheme is unconditionally unstable for the heat equation!)
