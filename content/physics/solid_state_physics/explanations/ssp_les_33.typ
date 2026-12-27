#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

- *Acceptor density:* In the exhaustion regime of the $p$-type sample, $p approx N_A$:
  $ N_A = sigma / (e mu_h) = 0.120 / (1.602 times 10^(-19) times 0.010) = 7.49 times 10^(19) thin "m"^(-3). $
- *Fermi levels (measured from $E_V = 0$):*
  - $p$-side: $E_(F,p) = k_B T ln(N_v / N_A) = 0.02585 ln((6.35 times 10^(24)) / (7.49 times 10^(19))) = 0.293 thin "eV"$.
  - $n$-side: $E_(F,n) = E_g - k_B T ln(N_c / N_D) = 1.49 - 0.02585 ln((7.94 times 10^(23)) / 10^(19)) = 1.198 thin "eV"$.
- *Equilibrium band bending:* When joined, the Fermi level aligns across the junction, shifting the conduction band by:
  $ e U_("eq") = E_(F,n) - E_(F,p) = 1.198 - 0.293 = 0.905 thin "eV" approx 0.91 thin "eV". $
