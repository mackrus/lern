#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Which statement accurately describes the electronic band structure and the lowest-energy interband transition of an *indirect-band-gap* semiconductor?

#align(center, box(width: 220pt, height: 150pt, {
  place(top + left, line(start: (25pt, 125pt), end: (205pt, 125pt), stroke: 1.2pt + black))
  place(top + left, line(start: (200.00pt, 127.75pt), end: (205.00pt, 125.00pt), stroke: 1.2pt + black))
  place(top + left, line(start: (200.00pt, 122.25pt), end: (205.00pt, 125.00pt), stroke: 1.2pt + black))
  place(top + left, line(start: (50pt, 130pt), end: (50pt, 15pt), stroke: 1.2pt + black))
  place(top + left, line(start: (52.75pt, 20.00pt), end: (50.00pt, 15.00pt), stroke: 1.2pt + black))
  place(top + left, line(start: (47.25pt, 20.00pt), end: (50.00pt, 15.00pt), stroke: 1.2pt + black))
  place(top + left, line(start: (28.00pt, 90.81pt), end: (38.00pt, 86.73pt), stroke: 1.8pt + rgb("#475569")))
  place(top + left, line(start: (38.00pt, 86.73pt), end: (48.00pt, 85.05pt), stroke: 1.8pt + rgb("#475569")))
  place(top + left, line(start: (48.00pt, 85.05pt), end: (58.00pt, 85.77pt), stroke: 1.8pt + rgb("#475569")))
  place(top + left, line(start: (58.00pt, 85.77pt), end: (68.00pt, 88.89pt), stroke: 1.8pt + rgb("#475569")))
  place(top + left, line(start: (68.00pt, 88.89pt), end: (78.00pt, 94.41pt), stroke: 1.8pt + rgb("#475569")))
  place(top + left, line(start: (78.00pt, 94.41pt), end: (88.00pt, 102.33pt), stroke: 1.8pt + rgb("#475569")))
  place(top + left, line(start: (88.00pt, 102.33pt), end: (98.00pt, 112.65pt), stroke: 1.8pt + rgb("#475569")))
  place(top + left, line(start: (98.00pt, 112.65pt), end: (108.00pt, 125.37pt), stroke: 1.8pt + rgb("#475569")))
  place(top + left, line(start: (108.00pt, 125.37pt), end: (118.00pt, 140.49pt), stroke: 1.8pt + rgb("#475569")))
  place(top + left, line(start: (118.00pt, 140.49pt), end: (128.00pt, 158.01pt), stroke: 1.8pt + rgb("#475569")))
  place(top + left, line(start: (128.00pt, 158.01pt), end: (138.00pt, 177.93pt), stroke: 1.8pt + rgb("#475569")))
  place(top + left, line(start: (138.00pt, 177.93pt), end: (148.00pt, 200.25pt), stroke: 1.8pt + rgb("#475569")))
  place(top + left, line(start: (90.00pt, 91.47pt), end: (100.00pt, 78.28pt), stroke: 1.8pt + rgb("#1d4ed8")))
  place(top + left, line(start: (100.00pt, 78.28pt), end: (110.00pt, 67.28pt), stroke: 1.8pt + rgb("#1d4ed8")))
  place(top + left, line(start: (110.00pt, 67.28pt), end: (120.00pt, 58.48pt), stroke: 1.8pt + rgb("#1d4ed8")))
  place(top + left, line(start: (120.00pt, 58.48pt), end: (130.00pt, 51.88pt), stroke: 1.8pt + rgb("#1d4ed8")))
  place(top + left, line(start: (130.00pt, 51.88pt), end: (140.00pt, 47.48pt), stroke: 1.8pt + rgb("#1d4ed8")))
  place(top + left, line(start: (140.00pt, 47.48pt), end: (150.00pt, 45.27pt), stroke: 1.8pt + rgb("#1d4ed8")))
  place(top + left, line(start: (150.00pt, 45.27pt), end: (160.00pt, 45.27pt), stroke: 1.8pt + rgb("#1d4ed8")))
  place(top + left, line(start: (160.00pt, 45.27pt), end: (170.00pt, 47.48pt), stroke: 1.8pt + rgb("#1d4ed8")))
  place(top + left, line(start: (170.00pt, 47.48pt), end: (180.00pt, 51.88pt), stroke: 1.8pt + rgb("#1d4ed8")))
  place(top + left, line(start: (180.00pt, 51.88pt), end: (190.00pt, 58.48pt), stroke: 1.8pt + rgb("#1d4ed8")))
  place(top + left, line(start: (190.00pt, 58.48pt), end: (200.00pt, 67.28pt), stroke: 1.8pt + rgb("#1d4ed8")))
  place(top + left, line(start: (50pt, 85pt), end: (155pt, 45pt), stroke: (paint: rgb("#dc2626"), thickness: 1.4pt, dash: "dashed")))
  place(top + left, line(start: (151.31pt, 49.35pt), end: (155.00pt, 45.00pt), stroke: 1.2pt + rgb("#dc2626")))
  place(top + left, line(start: (149.35pt, 44.21pt), end: (155.00pt, 45.00pt), stroke: 1.2pt + rgb("#dc2626")))
  place(top + left, dx: 36pt, dy: 12pt, text(size: 10pt)[$E$])
  place(top + left, dx: 196pt, dy: 129pt, text(size: 10pt)[$k$])
  place(top + left, dx: 45pt, dy: 129pt, text(size: 9pt)[$0$])
  place(top + left, dx: 120pt, dy: 20pt, text(size: 9pt, fill: rgb("#1d4ed8"))[CB])
  place(top + left, dx: 28pt, dy: 108pt, text(size: 9pt, fill: rgb("#475569"))[VB])
}))

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The valence-band maximum (VBM) and conduction-band minimum (CBM) occur at the same wave vector $k$, so the lowest-energy transition is vertical and requires only a photon.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The VBM and CBM occur at different wave vectors $k$, so the lowest-energy transition is diagonal in $E(k)$ space and requires both a photon (energy) and a phonon (momentum).

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The valence and conduction bands overlap at $k = 0$, allowing zero-energy excitations across the Fermi level.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The lowest-energy indirect transition has a larger energy than the direct vertical gap at the VBM.

#expl_page(include "../explanations/ssp_exam_25.typ")
#formulae_page(include "../formulae/ssp_exam_25.typ")
#steps_page(include "../solution_steps/ssp_exam_25.typ")
#prereq_page(include "../prerequisites/ssp_exam_25.typ")
