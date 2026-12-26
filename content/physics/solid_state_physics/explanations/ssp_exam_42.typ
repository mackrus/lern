#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Charge neutrality requires:
$ n + N_A^- = p + N_D^+. $

Since the donors and acceptors are present in equal concentrations ($N_D = N_A = 10^(20) thin "m"^(-3)$), they *exactly compensate* one another ($N_D - N_A = 0$), yielding:
$ n = p. $

Combined with the mass-action law $n p = n_i^2$, both carrier concentrations revert to their intrinsic value $n = p = n_i = 2.4 times 10^(19) thin "m"^(-3)$!

The conductivity is therefore the intrinsic conductivity of germanium at $300 thin "K"$:
$ sigma = e n_i (mu_e + mu_h) = (1.602 times 10^(-19))(2.4 times 10^(19))(0.39 + 0.19) = 2.23 thin "S/m". $

_(In practice, heavy ionized-impurity scattering would slightly reduce $mu_e$ and $mu_h$, so the true conductivity could be somewhat below this ideal value.)_
