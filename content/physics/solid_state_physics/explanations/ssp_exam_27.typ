#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

The electron concentration curve exhibits three distinct regimes:
- *Freeze-out regime (large $1000 / T$, low $T$):* Thermal energy is too low to ionize all donors, so $n$ drops exponentially with $1 / T$.
- *Exhaustion (extrinsic) plateau (intermediate $T$):* Essentially all donor atoms are ionized, while intrinsic excitation across the band gap is still negligible. Thus $n approx N_D = "const"$.
- *Intrinsic regime (small $1000 / T$, high $T$):* Thermal excitation across the band gap dominates, so $n$ rises steeply above $N_D$.

Reading the height of the flat exhaustion plateau directly from the logarithmic vertical axis gives:
$ N_D approx 10^(16) thin "cm"^(-3) = 10^(22) thin "m"^(-3). $
