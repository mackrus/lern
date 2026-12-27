#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

The FTCS amplification factor is $rho(xi) = 1 - 4 mu sin^2 (xi / 2)$. Since $0 <= sin^2 (xi / 2) <= 1$ and $mu > 0$, we automatically have $rho(xi) <= 1$. Requiring $rho(xi) >= -1$ for all $xi$ gives $1 - 4 mu >= -1 arrow.r mu <= 1/2$.
