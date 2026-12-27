#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Lax–Wendroff is derived from the second-order Taylor expansion in time paired with centered spatial differences, giving $cal(O)(Delta t^2 + h^2)$ accuracy for smooth solutions (stable for $|nu| <= 1$). Because it is a linear scheme of order higher than one, by Godunov's theorem it cannot be monotone in general and exhibits dispersive oscillations near discontinuities.
