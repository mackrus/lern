#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Neglecting the tiny thermal expansion of the sample geometry, resistance scales directly with resistivity ($R = (rho L) / A$), so the ratio $rho(T) / rho(T_0)$ equals $R(T) / R(T_0)$:
$ R(T) = R(T_0)[1 + alpha(T - T_0)]. $

Solving for the temperature coefficient of resistivity $alpha$:
$ alpha = (R(140 degree"C") - R(20 degree"C")) / (R(20 degree"C")(140 - 20) thin "K") = (69.0 - 46.0) / (46.0 times 120) thin "K"^(-1) = (23.0) / (5520) thin "K"^(-1) approx 4.17 times 10^(-3) thin "K"^(-1). $

Note that temperature differences are identical in degrees Celsius and kelvin ($Delta T = 120 degree"C" = 120 thin "K"$). Dividing by $T = 140$ instead of $Delta T = 120$ gives the distractor $3.57 times 10^(-3) thin "K"^(-1)$.
