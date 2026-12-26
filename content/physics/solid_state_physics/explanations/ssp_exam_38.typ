#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Compute $T^2$ and $C_V / T$ for each measurement:
- $T = 2$: $T^2 = 4$, $C_V / T = 0.890$
- $T = 3$: $T^2 = 9$, $C_V / T = 1.130$
- $T = 4$: $T^2 = 16$, $C_V / T = 1.465$
- $T = 6$: $T^2 = 36$, $C_V / T = 2.430$

A linear fit of $C_V / T = gamma + beta T^2$ gives:
- Intercept: $gamma = 0.697 thin "J kmol"^(-1) "K"^(-2) = 6.97 times 10^(-4) thin "J mol"^(-1) "K"^(-2)$
- Slope: $beta = 0.04813 thin "J kmol"^(-1) "K"^(-4) = 4.813 times 10^(-5) thin "J mol"^(-1) "K"^(-4)$.

*Fermi energy* (molar Sommerfeld formula, $Z = 1$):
$ gamma = (pi^2 / 2) (R k_B) / E_F arrow.r.double E_F = (pi^2 R k_B) / (2 gamma) = (pi^2 times 8.314 times 1.381 times 10^(-23)) / (2 times 6.97 times 10^(-4)) = 8.13 times 10^(-19) thin "J" approx 5.08 thin "eV". $

*Debye temperature* (molar Debye $T^3$ formula):
$ Theta_D = ((12 pi^4 R) / (5 beta))^(1 / 3) = ((233.78 times 8.314) / (4.813 times 10^(-5)))^(1 / 3) approx 343 thin "K". $
