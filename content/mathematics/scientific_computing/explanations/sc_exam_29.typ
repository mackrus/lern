#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

- *Plot A* is *Lax–Friedrichs*: monotone (no oscillations) with the strongest numerical diffusion/smearing of both jumps.
- *Plot B* is *Lax–Wendroff*: second-order accurate with sharp steep fronts, but dispersive, producing noticeable undershoots/overshoots near discontinuities.
- *Plot C* is *Upwind*: first-order and monotone (no oscillations), with roughly half the numerical diffusion of Lax–Friedrichs for typical CFL numbers.
