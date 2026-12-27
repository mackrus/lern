#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

For a 1D diatomic chain with equal spring constants $C$, ion masses $M_1, M_2$, and nearest-neighbour spacing $a_c$ (repeat period $2 a_c$):
- Acoustic slope at $k arrow.r 0$: $v_s = a_c sqrt((2 C) / (M_1 + M_2))$.
- Transverse optical frequency at $k = 0$: $omega_("TO")(0) = sqrt(2 C (1 / M_1 + 1 / M_2)) = sqrt((2 C (M_1 + M_2)) / (M_1 M_2))$.

Eliminating the unknown spring constant $C$:
$ omega_("TO")(0) = (v_s / a_c) (M_1 + M_2) / sqrt(M_1 M_2). $

Substituting $v_s = 2.75 times 10^3 thin "m/s"$, $a_c = 2.825 times 10^(-10) thin "m"$, and $(22.99 + 35.45) / sqrt(22.99 times 35.45) = 2.047$:
$ omega_("TO")(0) = (2.75 times 10^3) / (2.825 times 10^(-10)) times 2.047 = 1.993 times 10^(13) thin "rad/s". $

The corresponding electromagnetic wavelength is:
$ lambda = (2 pi c) / omega_("TO")(0) = (2 pi times 3.00 times 10^8) / (1.993 times 10^(13)) thin "m" approx 94.5 thin "μm" approx 95 thin "μm". $
