#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Compare the donor concentration to the intrinsic concentration:
$ N_D = 10^(20) thin "m"^(-3) > n_i = 2.4 times 10^(19) thin "m"^(-3) quad (N_D / n_i approx 4.2), $
so *extrinsic conductivity dominates* (though $n_i$ is close enough that we should solve charge neutrality exactly rather than ignore holes completely).

From charge neutrality $n - p = N_D$ and the mass-action law $n p = n_i^2$:
$ n = 1 / 2 (N_D + sqrt(N_D^2 + 4 n_i^2)) = 1 / 2 (10^(20) + sqrt(10^(40) + 4 (2.4 times 10^(19))^2)) = 1.055 times 10^(20) thin "m"^(-3). $
$ p = n_i^2 / n = (2.4 times 10^(19))^2 / (1.055 times 10^(20)) = 5.46 times 10^(18) thin "m"^(-3). $

The exact conductivity is:
$ sigma = e (n mu_e + p mu_h) = 1.602 times 10^(-19) (1.055 times 10^(20) times 0.39 + 5.46 times 10^(18) times 0.19) = 6.76 thin "S/m". $

(For comparison, the intrinsic conductivity alone is $sigma_i = e n_i (mu_e + mu_h) = 2.23 thin "S/m"$, and the naive extrinsic estimate $e N_D mu_e$ is $6.25 thin "S/m"$.)
