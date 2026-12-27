#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

For a 1D linear chain of spacing $d_(111)$, mass $m = 26.98 times 1.6605 times 10^(-27) = 4.480 times 10^(-26) thin "kg"$, and spring constant $C = 28 thin "N/m"$:
$ omega(k) = 2 sqrt(C / m) |sin((k d_(111)) / 2)|. $

*Sound velocity* (long-wavelength limit $k d_(111) << 1$):
$ v_s = lim_(k arrow.r 0) (dif omega) / (dif k) = d_(111) sqrt(C / m) = (2.338 times 10^(-10)) sqrt(28 / (4.480 times 10^(-26))) = 5846 thin "m/s" approx 5850 thin "m/s". $

*Maximum frequency* (at $k d_(111) = pi$):
$ omega_("max") = 2 sqrt(C / m) = 5.00 times 10^(13) thin "rad/s" arrow.r.double f_("max") = omega_("max") / (2 pi) approx 7.96 thin "THz". $
