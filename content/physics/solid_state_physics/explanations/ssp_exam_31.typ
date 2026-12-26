#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

For a tetragonal unit cell ($a = b eq.not c$, all angles $90 degree$), combining Bragg's law with the interplanar spacing gives:
$ 1 / d_(h k l)^2 = (h^2 + k^2) / a^2 + l^2 / c^2 = (4 sin^2 theta) / lambda^2. $

Compute $y = (4 sin^2 theta) / lambda^2$ for each peak (with $lambda = 1.54 thin "Å"$):
- $(101)$, $theta = 14.32 degree$: $sin^2 theta = 0.06118$ $arrow.r$ $y = 0.10318 thin "Å"^(-2)$
- $(110)$, $theta = 15.91 degree$: $sin^2 theta = 0.07515$ $arrow.r$ $y = 0.12674 thin "Å"^(-2)$
- $(112)$, $theta = 24.30 degree$: $sin^2 theta = 0.16934$ $arrow.r$ $y = 0.28562 thin "Å"^(-2)$
- $(211)$, $theta = 27.38 degree$: $sin^2 theta = 0.21150$ $arrow.r$ $y = 0.35672 thin "Å"^(-2)$

From $(110)$ directly ($l = 0$):
$ 2 / a^2 = 0.12674 thin "Å"^(-2) arrow.r.double a = 3.972 thin "Å". $

Substituting into $(101)$:
$ 1 / c^2 = 0.10318 - 1 / a^2 = 0.10318 - 0.06337 = 0.03981 thin "Å"^(-2) arrow.r.double c = 5.012 thin "Å". $

(A least-squares fit across all four peaks gives $a = 3.972 thin "Å"$ and $c = 5.018 thin "Å"$, rounding to $a = 3.97 thin "Å"$ and $c = 5.02 thin "Å"$.)
