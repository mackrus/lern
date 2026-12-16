#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

From the cubic quadratic form $sin^2 theta = (lambda^2 / (4 a^2)) (h^2 + k^2 + l^2) = (lambda^2 / (4 a^2)) N$, each peak's $sin^2 theta$ is directly proportional to the integer $N = h^2 + k^2 + l^2$.

Dividing every $sin^2 theta$ value by $sin^2 theta_1 = 0.03063$ yields the ratios:
$ 0.03063 / 0.03063 : 0.06125 / 0.03063 : 0.09188 / 0.03063 : 0.12250 / 0.03063 approx 1 : 2 : 3 : 4. $

Two cubic Bravais lattices start with ratios $1 : 2 : 3 : 4$:
- Multiplying by $1$ gives $N = 1, 2, 3, 4$, which matches simple cubic (sc), where the next allowed peak is $N = 5$.
- Multiplying by $2$ gives $N = 2, 4, 6, 8$, which matches body-centred cubic (bcc), where $N = 10$ follows and $N = 7$ is absent (in fact $N = 7$ cannot be formed as a sum of three squares, and bcc forbids all odd $h + k + l$).

Since Peak 5 appears at $N = 10$ (and $N = 5$ is absent), the lattice is *body-centred cubic (bcc)*, and Peak 1 corresponds to $N = 2$, whose Miller indices are $(110)$ since $1^2 + 1^2 + 0^2 = 2$.
