#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

In an indirect-band-gap semiconductor (such as Si or Ge), the valence-band maximum (VBM) and conduction-band minimum (CBM) sit at *different* crystal momenta $bold(k)_"VBM" eq.not bold(k)_"CBM"$.

- On an $E(k)$ diagram, the lowest-energy transition connects the VBM diagonally to the CBM, with energy $E_g = E_("CBM") - E_("VBM")$ (smaller than the direct vertical gap at $bold(k)_"VBM"$).
- Because a visible/near-IR photon carries negligible crystal momentum ($k_("photon") approx 0$), it alone can only drive nearly *vertical* transitions.
- Therefore, an indirect transition requires the simultaneous absorption or emission of a *phonon* to supply the missing momentum $Delta bold(k) = bold(k)_"CBM" - bold(k)_"VBM"$, making indirect absorption much weaker than direct absorption.
