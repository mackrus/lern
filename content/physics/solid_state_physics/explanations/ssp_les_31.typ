#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Using $k_B T = 0.02585 thin "eV"$ at $300 thin "K"$:

- *(a) Minority hole concentration:* From the mass-action law $n p = n_i^2 = N_c N_v e^(-E_g / (k_B T))$:
  $ n_i^2 = (1.04 times 10^(19))(6.0 times 10^(18)) e^(-0.67 / 0.02585) = 3.46 times 10^(26) thin "cm"^(-6). $
  $ p = n_i^2 / n = (3.46 times 10^(26)) / 10^(17) = 3.46 times 10^9 thin "cm"^(-3) approx 3.5 times 10^9 thin "cm"^(-3). $
- *(b) Fermi level:* From $p = N_v e^(-(E_F - E_V) / (k_B T))$:
  $ E_F = k_B T ln(N_v / p) = 0.02585 thin ln((6.0 times 10^(18)) / 10^(14)) = 0.284 thin "eV". $
