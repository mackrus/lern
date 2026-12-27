#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

At $T = 200 thin "K"$ ($k_B T = 0.01723 thin "eV"$), the donor level sits at $E_D = E_g - E_d = 1.074 thin "eV"$.

Charge neutrality (neglecting tiny holes $p$) states $n = N_D^+ = N_D - N_D^0$:
$ N_c e^((E_F - E_g) / (k_B T)) = N_D / (1 + g e^((E_F - E_D) / (k_B T))). $

Checking whether nearly all donors are ionized: if $n approx N_D = 5 times 10^(20) thin "m"^(-3)$, then
$ E_F = E_g - k_B T ln(N_c / N_D) = 1.124 - 0.01723 ln((1.37 times 10^(25)) / (5 times 10^(20))) = 0.948 thin "eV" approx 0.95 thin "eV". $

Since $E_F = 0.948 thin "eV"$ lies well below $E_D = 1.074 thin "eV"$ (by $0.126 thin "eV" approx 7.3 thin k_B T$), almost all donors are indeed ionized! The unionized donor concentration (with spin degeneracy $g = 2$) is:
$ N_D^0 = N_D / (1 + 1 / 2 e^((E_D - E_F) / (k_B T))) = (5 times 10^(20)) / (1 + 0.5 e^(7.31)) approx 6.64 times 10^(17) thin "m"^(-3). $

_(Note: neglecting spin degeneracy, i.e. $g = 1$, gives $3.3 times 10^(17) thin "m"^(-3)$, still under $0.2%$ of $N_D$.)_
