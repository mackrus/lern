#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

At very low temperatures ($T << Theta_D, T_F$), the total heat capacity of a simple metal is the sum of two contributions:
$ C_V = C_("el") + C_("ph") = gamma T + beta T^3. $

Dividing both sides by $T$ linearizes the relationship in terms of $T^2$:
$ C_V / T = gamma + beta T^2. $

- The *electronic contribution* ($gamma T$) gives the *$y$-intercept* $gamma$ as $T^2 arrow.r 0$.
- The *lattice (phonon) contribution* ($beta T^3$) gives the *slope* $beta$ of the straight line.
