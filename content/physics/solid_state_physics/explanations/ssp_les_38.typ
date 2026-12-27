#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Linear regression of $C_V / T = gamma + beta T^2$ gives:
- Intercept: $gamma = 110.8 thin "J m"^(-3) "K"^(-2)$
- Slope: $beta = 5.99 thin "J m"^(-3) "K"^(-4)$.

For fcc Ca ($a = 5.58 thin "Å"$), the *atomic* density is $n_("ion") = 4 / a^3 = 2.302 times 10^(28) thin "m"^(-3)$, and the *valence-electron* density ($Z = 2$) is $n_e = 2 n_("ion") = 4.605 times 10^(28) thin "m"^(-3)$.

- *Debye frequency* (uses $n_("ion")$):
  $ Theta_D = ((12 pi^4 n_("ion") k_B) / (5 beta))^(1 / 3) approx 231.5 thin "K" arrow.r.double omega_D = (k_B Theta_D) / planck approx 3.03 times 10^(13) thin "rad/s". $
- *Fermi energy* (uses $n_e = 2 n_("ion")$):
  $ E_F = (pi^2 n_e k_B^2) / (2 gamma) approx 2.44 thin "eV". $
