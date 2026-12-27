#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Each primitive vector connects a corner atom to an adjacent face centre:
$ |bold(a)'| = |bold(b)'| = |bold(c)'| = 1 / 2 sqrt(a^2 + a^2) = a / sqrt(2). $

Using the dot product for any pair of primitive vectors (e.g. $bold(a)'$ and $bold(b)'$):
$ bold(a)' dot bold(b)' = 1 / 4 (bold(b) + bold(c)) dot (bold(a) + bold(c)) = 1 / 4 |bold(c)|^2 = a^2 / 4. $

Therefore:
$ cos alpha' = (bold(b)' dot bold(c)') / (|bold(b)'| |bold(c)'|) = (a^2 / 4) / (a^2 / 2) = 1 / 2 arrow.r.double alpha' = beta' = gamma' = 60 degree. $

(Unlike a general rhombohedral Bravais lattice, which allows arbitrary equal angles $alpha' eq.not 60 degree$, the specific angle $60 degree$ gives full cubic symmetry with three-fold axes along all four body diagonals.)
