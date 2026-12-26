#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

For an intrinsic semiconductor, the conductivity is $sigma = e n_i (mu_e + mu_h)$. The intrinsic carrier concentration scales as:
$ n_i (T) = sqrt(N_c N_v) exp(- E_g / (2 k_B T)) prop T^(3/2) exp(- E_g / (2 k_B T)). $

Because the mobilities are assumed to scale as $mu prop T^(-3/2)$, the $T^(3/2)$ and $T^(-3/2)$ prefactors cancel exactly:
$ sigma(T) prop exp(- E_g / (2 k_B T)) arrow.r.double R(T) prop 1 / sigma(T) prop exp(+ E_g / (2 k_B T)). $

Taking the natural logarithm gives a straight line against $1 / T$:
$ ln R = "const" + E_g / (2 k_B) (1 / T). $

A linear regression over all seven points yields slope $m = 3918 thin "K"$. Therefore:
$ E_g = 2 k_B m = 2 times (8.617 times 10^(-5) thin "eV/K") times 3918 thin "K" = 0.675 thin "eV" approx 0.67 thin "eV". $
