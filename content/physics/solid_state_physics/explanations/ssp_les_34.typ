#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

First check the intrinsic carrier concentration at $450 thin "K"$ ($m_e^* = m_h^* = m_e$):
$ N_c = N_v = 2 ((2 pi m_e k_B T) / h^2)^(3/2) = 4.62 times 10^(25) thin "m"^(-3). $
$ n_i = N_c exp(-E_g / (2 k_B T)) = (4.62 times 10^(25)) exp(-1.124 / (2 times 0.03878)) = 2.34 times 10^(19) thin "m"^(-3). $

Since $N_D = 10^(21) thin "m"^(-3) >> n_i$, the semiconductor is strongly extrinsic ($n approx N_D = 10^(21) thin "m"^(-3)$ and $p = n_i^2 / N_D = 5.48 times 10^(17) thin "m"^(-3)$).

Thus:
$ sigma = e (n mu_e + p mu_h) approx e N_D mu_e = (1.602 times 10^(-19))(10^(21))(0.14) = 22.4 thin "S/m". $
