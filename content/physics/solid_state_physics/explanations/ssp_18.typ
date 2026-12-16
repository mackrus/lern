#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Since $R_H = (U_H thin t) / (I thin B)$ is a product/quotient of independent measurements, their fractional uncertainties add in quadrature:
$ (Delta R_H) / (|R_H|) = sqrt(((Delta U_H) / U_H)^2 + ((Delta t) / t)^2 + ((Delta I) / I)^2 + ((Delta B) / B)^2). $

Substituting the given percentages:
$ (Delta R_H) / (|R_H|) = sqrt((1.0%)^2 + (5.0%)^2 + (0.5%)^2 + (2.0%)^2) = sqrt(1.0 + 25.0 + 0.25 + 4.0) thin % = sqrt(30.25) thin % = 5.5%. $

Because $((Delta t) / t)^2 = 25$ accounts for over $82%$ of the total variance ($25 / 30.25$), the uncertainty is overwhelmingly *dominated by the sample thickness $t$*.

Common pitfall: adding fractional uncertainties linearly ($1.0 + 0.5 + 2.0 + 5.0 = 8.5%$) overestimates the combined uncertainty when errors are independent.
