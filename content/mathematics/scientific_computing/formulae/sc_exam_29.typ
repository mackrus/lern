#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
*Key Formulae:*
- Upwind diffusion vs Lax–Friedrichs: both are first-order monotone; LF adds extra $h^2 / (2 Delta t)$ diffusion when $|nu| < 1$.
- Lax–Wendroff: second-order dispersive (non-monotone by Godunov's theorem).
