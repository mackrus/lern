#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

In Coupled mode, the displayed sample angle is $beta = theta = 7.25 degree$, so the detector diffraction angle is:
$ 2 theta = 2 beta = 14.50 degree. $

For the $(200)$ reflection of a cubic crystal, $N = h^2 + k^2 + l^2 = 2^2 + 0^2 + 0^2 = 4$, so $sqrt(N) = 2$. Using Bragg's law with the intensity-weighted mean Mo $K alpha$ wavelength $overline(lambda) = 0.7107 thin "Å"$:
$ a = (overline(lambda) sqrt(h^2 + k^2 + l^2)) / (2 sin theta) = (0.7107 thin "Å" times 2) / (2 sin(7.25 degree)) = (1.4214 thin "Å") / (2 times 0.1262) approx 5.632 thin "Å". $

Common pitfalls:
- Using $N = 1$ instead of $N = 4$ gives $2.816 thin "Å"$.
- Using $N = 2$ gives $3.982 thin "Å"$.
- Halving $beta$ again ($theta = 7.25 degree / 2$) gives $11.24 thin "Å"$.
