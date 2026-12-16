#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

First halve the measured diffraction angle $2 theta$ to get the Bragg angle:
$ theta = (28.68 degree) / 2 = 14.34 degree. $

For the $(220)$ planes, the sum of squared Miller indices is $N = 2^2 + 2^2 + 0^2 = 8$. Combining Bragg's law ($lambda = 2 d sin theta$) with the cubic interplanar spacing ($d = a / sqrt(h^2 + k^2 + l^2)$) gives:
$ a = (lambda sqrt(h^2 + k^2 + l^2)) / (2 sin theta) = (0.7093 thin "Å" times sqrt(8)) / (2 sin(14.34 degree)) = (2.0062 thin "Å") / (0.4953) approx 4.050 thin "Å". $

Common pitfalls:
- Using $2 theta$ instead of $theta$ in $sin theta$ gives $2.09 thin "Å"$ (close to $2.025 thin "Å"$).
- Dropping $sqrt(8)$ in favour of $2$ gives $2.864 thin "Å"$.
