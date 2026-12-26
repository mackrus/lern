#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

In the nearly-free-electron (weak periodic potential) model, a periodic potential $V(x) = sum_G V_G e^(i G x)$ strongly perturbs degenerate free-electron states connected by a reciprocal lattice vector $G = n (2 pi / a)$:

- At the Brillouin zone boundaries $k = plus.minus pi / a$, branch 1 meets branches 2 and 3 degenerately (Bragg condition). The periodic potential mixes them into standing waves, opening an *energy gap* of width $Delta E = 2 |V_(2 pi / a)|$.
- The same splitting occurs at higher-order degeneracies (such as where branches 2 and 3 cross at $k = 0$, giving a gap $2 |V_(4 pi / a)|$).
- Away from the crossings the dispersion remains nearly parabolic, while approaching each boundary the bands bend and meet it horizontally with zero slope ($(dif E) / (dif k) = 0$, zero group velocity).
