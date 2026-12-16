#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

First compute the resistivity from $R = U_R / I = rho thin l / (w t)$:
$ rho = (U_R) / I dot (w t) / l = (0.94 thin "V") / (0.020 thin "A") dot ((0.010 thin "m")(0.001 thin "m")) / (0.020 thin "m") = 47.0 thin Omega times 5.0 times 10^(-4) thin "m" = 0.0235 thin Omega dot "m". $

Then compute the Hall mobility:
$ mu_H = (|R_H|) / rho = (8.56 times 10^(-3) thin "m"^3 / "C") / (0.0235 thin Omega dot "m") approx 0.364 thin "m"^2 / ("V" dot "s") = 3643 thin "cm"^2 / ("V" dot "s"). $

Common pitfall: misreading $U_R = 0.94 thin "V"$ as $0.94 thin "mV"$ yields $rho = 2.35 times 10^(-5) thin Omega dot "m"$ and an unphysically large mobility $mu_H = 364 thin "m"^2 / ("V" dot "s")$.
