#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

From the plot, the linear fit $C_V / T = gamma + beta T^2$ has:
- Intercept: $gamma = 35 thin "J m"^(-3) "K"^(-2)$
- Slope: $beta = (160 - 40) / (0.25 - 0.01) = 120 / 0.24 = 500 thin "J m"^(-3) "K"^(-4)$.

Since $"Cs"$ is bcc ($2$ atoms per conventional cell, $Z = 1$ valence electron per atom), the atomic and valence-electron number density is:
$ n = 2 / a^3 = 2 / (6.14 times 10^(-10) thin "m")^3 = 8.640 times 10^(27) thin "m"^(-3). $

*Debye temperature:* From the volumetric Debye $T^3$ coefficient $beta = (12 pi^4) / 5 (n k_B) / Theta_D^3$:
$ Theta_D = ((12 pi^4 n k_B) / (5 beta))^(1 / 3) = ((233.78 times 8.640 times 10^(27) times 1.381 times 10^(-23)) / 500)^(1 / 3) approx 38.2 thin "K". $

*Fermi energy:* From the volumetric Sommerfeld coefficient $gamma = (pi^2 / 2) (n k_B^2) / E_F$:
$ E_F = (pi^2 n k_B^2) / (2 gamma) = (pi^2 times 8.640 times 10^(27) times (1.381 times 10^(-23))^2) / (2 times 35) = 2.323 times 10^(-19) thin "J" approx 1.45 thin "eV". $

*Fermi velocity:*
$ v_F = sqrt((2 E_F) / m_e) = sqrt((2 times 2.323 times 10^(-19)) / (9.109 times 10^(-31))) approx 7.14 times 10^5 thin "m/s". $
