#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

The bcc atomic/electron density of cesium is $n = 2 / (6.14 times 10^(-10))^3 = 8.640 times 10^(27) thin "m"^(-3)$.

- *Debye temperature:*
  $ Theta_D = ((12 pi^4 n k_B) / (5 beta))^(1 / 3) = ((233.78 times 8.640 times 10^(27) times 1.381 times 10^(-23)) / 508)^(1 / 3) approx 38.0 thin "K". $
- *Fermi energy from heat capacity:*
  $ E_F = (pi^2 n k_B^2) / (2 gamma) = (pi^2 times 8.640 times 10^(27) times (1.381 times 10^(-23))^2) / (2 times 33) = 2.46 times 10^(-19) thin "J" approx 1.54 thin "eV". $
- *Free-electron prediction:*
  $ E_F^("fe") = (planck^2 (3 pi^2 n)^(2 / 3)) / (2 m_e) approx 1.54 thin "eV". $

The thermal effective mass ratio is $m^* / m_e = E_F^("fe") / E_F approx 1.00$ (alkali metals are nearly ideal free-electron gases).
