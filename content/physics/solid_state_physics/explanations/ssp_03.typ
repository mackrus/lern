#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

First find the Bragg angle $theta$ and convert the angular uncertainty $Delta theta$ into radians (since $(dif) / (dif theta) (sin theta) = cos theta$ holds when $theta$ is in radians):
$ theta = (20.53 degree) / 2 = 10.265 degree, $
$ Delta theta = 0.05 degree times (pi) / (180 degree) = 8.727 times 10^(-4) thin "rad". $

Now evaluate the fractional uncertainty:
$ (Delta a) / a = |cot(10.265 degree)| times 8.727 times 10^(-4) = 5.521 times 8.727 times 10^(-4) = 0.00482 thin (0.48%). $

Multiplying by $a = 5.63 thin "Å"$ gives the absolute uncertainty:
$ Delta a = 5.63 thin "Å" times 0.00482 approx 0.027 thin "Å". $

Common pitfalls:
- Forgetting to convert $Delta theta$ from degrees to radians gives $1.55 thin "Å"$.
- Using $Delta(2 theta) = 0.10 degree$ instead of $Delta theta = 0.05 degree$ doubles the result to $0.054 thin "Å"$.
- Reporting $(Delta a) / a = 0.0048$ (dimensionless) as if it were $Delta a$ in Ångströms gives $0.0048 thin "Å"$.
