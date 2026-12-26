#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

For an intrinsic semiconductor, $sigma = e n_i (mu_e + mu_h)$ with $n_i prop T^(3/2) exp(- E_g / (2 k_B T))$. Since $mu prop T^(-3/2)$, the power-law prefactors cancel:
$ sigma(T) prop exp(- E_g / (2 k_B T)). $

Forming the ratio at $T_2 = 450 thin "K"$ and $T_1 = 300 thin "K"$:
$ (sigma(T_2)) / (sigma(T_1)) = 200 = exp(E_g / (2 k_B) (1 / T_1 - 1 / T_2)). $

Solving for $E_g$:
$ E_g = (2 k_B ln 200) / (1 / 300 - 1 / 450) = (2 times 8.617 times 10^(-5) thin "eV/K" times 5.298) / (1.111 times 10^(-3) thin "K"^(-1)) = 0.822 thin "eV". $
