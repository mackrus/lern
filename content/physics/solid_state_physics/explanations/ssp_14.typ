#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

First extract the sample resistivity $rho$ from the longitudinal resistance $R = U_R / I = rho thin l / (w t)$, where the cross-sectional area is $A = w t$:
$ rho = (U_R) / (I) dot (w t) / (l) = (0.120 thin "V") / (0.020 thin "A") dot ((10 times 10^(-3) thin "m")(1.0 times 10^(-3) thin "m")) / (20 times 10^(-3) thin "m") = 6.0 thin Omega times 5.0 times 10^(-4) thin "m" = 3.0 times 10^(-3) thin Omega dot "m". $

Then compute the Hall mobility:
$ mu_H = (|R_H|) / rho = (8.0 times 10^(-4) thin "m"^3 / "C") / (3.0 times 10^(-3) thin Omega dot "m") approx 0.267 thin "m"^2 / ("V" dot "s") = 2667 thin "cm"^2 / ("V" dot "s"). $
