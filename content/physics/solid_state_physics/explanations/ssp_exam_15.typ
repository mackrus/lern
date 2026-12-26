#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

The Debye model gives the molar heat capacity as:
$ C_V = 9 R (T / Theta_D)^3 integral_0^(Theta_D / T) (t^4 e^t) / ((e^t - 1)^2) dif t = 3 R thin f_D (Theta_D / T). $

Because $T = 200 thin "K"$ is not far below $Theta_D = 645 thin "K"$ ($Theta_D / T = 3.225$), we are in the intermediate regime where neither the low-$T$ $T^3$ approximation nor the high-$T$ Dulong–Petit limit is accurate.

Using $R = 8.314 thin "J mol"^(-1) "K"^(-1)$ and $f_D (3.225) = 0.6255$:
$ C_V = 3 times 8.314 times 0.6255 thin "J mol"^(-1) "K"^(-1) = 15.60 thin "J mol"^(-1) "K"^(-1). $

(Note that the naive $T^3$ law would severely overestimate this as $approx 58 thin "J mol"^(-1) "K"^(-1)$, well above the Dulong–Petit ceiling of $3 R = 24.94 thin "J mol"^(-1) "K"^(-1)$.)
