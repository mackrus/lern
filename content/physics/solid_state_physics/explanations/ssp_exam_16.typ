#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

At $T = 20 thin "K"$, we have $T / Theta_D = 20 / 165 = 0.121$ ($Theta_D / T = 8.25 >> 1$), so the low-temperature Debye $T^3$ approximation applies:
$ C_V = (12 pi^4) / 5 R (T / Theta_D)^3. $

Using $R = 8.314 thin "J mol"^(-1) "K"^(-1)$ and $(12 pi^4) / 5 approx 233.78$:
$ C_V = 233.78 times 8.314 times (20 / 165)^3 thin "J mol"^(-1) "K"^(-1) = 1943.7 times 1.781 times 10^(-3) = 3.46 thin "J mol"^(-1) "K"^(-1). $

(The exact Debye integral at $x = 8.25$ gives $3.19 thin "J mol"^(-1) "K"^(-1)$ because the upper limit has not quite reached infinity; the electronic term $gamma T approx 0.015 thin "J mol"^(-1) "K"^(-1)$ is negligible at $20 thin "K"$.)
