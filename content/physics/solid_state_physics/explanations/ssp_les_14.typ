#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

For an infinite lattice, the lattice sum yields infinitely sharp Dirac delta peaks at $Delta bold(k) = bold(G)$. For a finite crystallite containing $N$ unit cells of size $a$ ($D = N a$), the scattered amplitude is truncated to a finite geometric sum (or multiplied by a boxcar window in real space), whose Fourier transform is a $"sinc"$-like peak of reciprocal-space width $Delta k approx 2 pi / D$.

Differentiating Bragg's law $2 d sin theta = lambda$ gives the *Scherrer formula* for the full width at half maximum (FWHM) $Delta(2 theta)$ (in radians):
$ Delta(2 theta) approx (K lambda) / (D cos theta), $
where $K approx 0.9$ is a dimensionless shape factor.
