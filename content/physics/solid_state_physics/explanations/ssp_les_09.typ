#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

1. *Duality of fcc and bcc:* Taking the standard primitive vectors of fcc ($bold(a)_1 = a / 2 (hat(y) + hat(z))$, etc.) and computing $bold(b)_i = 2 pi (bold(a)_j times bold(a)_k) / V$ yields the primitive vectors of a *bcc* lattice with conventional cube side $4 pi / a$. Conversely, the reciprocal of the reciprocal lattice returns the original real-space lattice because $bold(a)_i dot bold(b)_j = 2 pi delta_(i j)$.
2. *Fourier expansion:* Periodicity requires $f(bold(r) + bold(R)) = f(bold(r))$ for every lattice vector $bold(R)$, which demands $e^(i bold(k) dot bold(R)) = 1$, i.e. $bold(k) dot bold(R) = 2 pi n$ ($n in ZZ$). That is precisely the defining condition for $bold(k)$ to be a reciprocal lattice vector $bold(G)$.
