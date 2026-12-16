#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

In a four-terminal measurement, the voltage drop directly across the sample is $V_"sample" = V_"out" / G$, because the high-impedance instrumentation preamplifier scales the tiny sample voltage by its gain $G = 1000$ while drawing negligible current through the voltage leads.

Applying Ohm's law gives:
$ R = V_"sample" / I = V_"out" / (G dot I) = (18.4 times 10^(-3) thin "V") / (1000 times 0.400 thin "A") = 4.60 times 10^(-5) thin Omega = 46.0 thin mu Omega. $

Common pitfalls:
- Forgetting to divide by the amplifier gain $G = 1000$ gives $4.60 times 10^(-2) thin Omega$.
- Multiplying $V_"sample"$ by $I$ instead of dividing gives $7.36 times 10^(-6) thin Omega$.
- Computing $G dot I / V_"out"$ gives $2.17 times 10^4 thin Omega^(-1)$.
