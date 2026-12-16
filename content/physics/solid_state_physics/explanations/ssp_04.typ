#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Differentiating Bragg's law gives $(Delta a) / a = |cot theta| thin Delta theta$.
- As $theta -> 90 degree$ (back-reflection / high angles), $cot theta = (cos theta) / (sin theta) -> 0$, so a given angular measurement uncertainty $Delta theta$ produces the *smallest* fractional uncertainty $(Delta a) / a$.
- Conversely, as $theta -> 0 degree$, $cot theta -> infinity$, making low-angle peaks much less precise for determining $a$.
- Taking an unweighted arithmetic mean reduces random scatter, *not* a systematic offset in $2 theta$ (such as zero-offset or sample displacement); systematic errors shift every peak in the same direction (e.g. $(Delta a) / a prop cos theta cot theta$ for sample displacement) and are handled by extrapolation against $cos^2 theta$ or $(cos^2 theta) / (sin theta) + (cos^2 theta) / theta$.
- Because $Delta theta = ((Delta lambda) / lambda) tan theta$, the $K alpha_1 slash K alpha_2$ wavelength doublet splits further apart at *high* angles ($tan theta$ large), not at very low angles.
