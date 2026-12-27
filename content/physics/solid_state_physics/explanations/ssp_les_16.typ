#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

The dispersion relation for a 1D monoatomic chain with spring constant $C$ and atomic mass $m$ is:
$ omega(k) = sqrt((4 C) / m) |sin((k a) / 2)|. $

At the Brillouin zone boundary ($k a = plus.minus pi$), $|sin(pi / 2)| = 1$, giving the maximum angular frequency:
$ omega_("max") = sqrt((4 C) / m) arrow.r.double m = (4 C) / (omega_("max")^2). $

Substituting $C = 6 thin "N/m"$ and $omega_("max") = 1.4 times 10^(13) thin "s"^(-1)$:
$ m = (4 times 6) / ((1.4 times 10^(13))^2) = 24 / (1.96 times 10^(26)) = 1.224 times 10^(-25) thin "kg" approx 73.7 thin "u". $
