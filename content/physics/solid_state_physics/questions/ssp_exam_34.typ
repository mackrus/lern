#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

For cesium, a low-temperature plot of $C_V / T$ versus $T^2$ is linear with $y$-intercept $gamma = 35 thin "J m"^(-3) "K"^(-2)$ and passes through $(0.01, 40)$ and $(0.25, 160)$ (in SI units). Calculate the Debye temperature $Theta_D$, Fermi energy $E_F$, and Fermi velocity $v_F$ of cesium. _(Cesium is bcc with lattice constant $a = 6.14 thin "Å"$ and $1$ valence electron per atom.)_

#align(center, box(width: 245pt, height: 185pt, {
  place(top + left, line(start: (45pt, 150.0pt), end: (225pt, 150.0pt), stroke: 0.4pt + rgb("#cbd5e1")))
  place(top + left, dx: 20pt, dy: 145.0pt, text(size: 8.5pt)[0])
  place(top + left, line(start: (45pt, 118.0pt), end: (225pt, 118.0pt), stroke: 0.4pt + rgb("#cbd5e1")))
  place(top + left, dx: 20pt, dy: 113.0pt, text(size: 8.5pt)[50])
  place(top + left, line(start: (45pt, 86.0pt), end: (225pt, 86.0pt), stroke: 0.4pt + rgb("#cbd5e1")))
  place(top + left, dx: 20pt, dy: 81.0pt, text(size: 8.5pt)[100])
  place(top + left, line(start: (45pt, 54.0pt), end: (225pt, 54.0pt), stroke: 0.4pt + rgb("#cbd5e1")))
  place(top + left, dx: 20pt, dy: 49.0pt, text(size: 8.5pt)[150])
  place(top + left, line(start: (45pt, 22.0pt), end: (225pt, 22.0pt), stroke: 0.4pt + rgb("#cbd5e1")))
  place(top + left, dx: 20pt, dy: 17.0pt, text(size: 8.5pt)[200])
  place(top + left, line(start: (45.0pt, 150pt), end: (45.0pt, 146pt), stroke: 0.9pt + black))
  place(top + left, dx: 37.0pt, dy: 154pt, text(size: 8pt)[0])
  place(top + left, line(start: (75.0pt, 150pt), end: (75.0pt, 146pt), stroke: 0.9pt + black))
  place(top + left, dx: 67.0pt, dy: 154pt, text(size: 8pt)[0.05])
  place(top + left, line(start: (105.0pt, 150pt), end: (105.0pt, 146pt), stroke: 0.9pt + black))
  place(top + left, dx: 97.0pt, dy: 154pt, text(size: 8pt)[0.1])
  place(top + left, line(start: (135.0pt, 150pt), end: (135.0pt, 146pt), stroke: 0.9pt + black))
  place(top + left, dx: 127.0pt, dy: 154pt, text(size: 8pt)[0.15])
  place(top + left, line(start: (165.0pt, 150pt), end: (165.0pt, 146pt), stroke: 0.9pt + black))
  place(top + left, dx: 157.0pt, dy: 154pt, text(size: 8pt)[0.2])
  place(top + left, line(start: (195.0pt, 150pt), end: (195.0pt, 146pt), stroke: 0.9pt + black))
  place(top + left, dx: 187.0pt, dy: 154pt, text(size: 8pt)[0.25])
  place(top + left, line(start: (225.0pt, 150pt), end: (225.0pt, 146pt), stroke: 0.9pt + black))
  place(top + left, dx: 217.0pt, dy: 154pt, text(size: 8pt)[0.3])
  place(top + left, line(start: (45pt, 150pt), end: (228pt, 150pt), stroke: 1.2pt + black))
  place(top + left, line(start: (45pt, 150pt), end: (45pt, 20pt), stroke: 1.2pt + black))
  place(top + left, line(start: (45pt, 127.60pt), end: (51.00pt, 124.40pt), stroke: (paint: rgb("#dc2626"), thickness: 1.1pt, dash: "dashed")))
  place(top + left, line(start: (51.00pt, 124.40pt), end: (69.00pt, 114.80pt), stroke: 1.6pt + rgb("#1d4ed8")))
  place(top + left, line(start: (69.00pt, 114.80pt), end: (99.00pt, 98.80pt), stroke: 1.6pt + rgb("#1d4ed8")))
  place(top + left, line(start: (99.00pt, 98.80pt), end: (141.00pt, 76.40pt), stroke: 1.6pt + rgb("#1d4ed8")))
  place(top + left, line(start: (141.00pt, 76.40pt), end: (195.00pt, 47.60pt), stroke: 1.6pt + rgb("#1d4ed8")))
  place(top + left, dx: 48.80pt, dy: 122.20pt, circle(radius: 2.2pt, fill: rgb("#1d4ed8")))
  place(top + left, dx: 66.80pt, dy: 112.60pt, circle(radius: 2.2pt, fill: rgb("#1d4ed8")))
  place(top + left, dx: 96.80pt, dy: 96.60pt, circle(radius: 2.2pt, fill: rgb("#1d4ed8")))
  place(top + left, dx: 138.80pt, dy: 74.20pt, circle(radius: 2.2pt, fill: rgb("#1d4ed8")))
  place(top + left, dx: 192.80pt, dy: 45.40pt, circle(radius: 2.2pt, fill: rgb("#1d4ed8")))
  place(top + left, dx: 118pt, dy: 168pt, text(size: 9.5pt)[$T^2$ ($"K"^2$)])
  place(top + left, dx: 2pt, dy: 4pt, text(size: 9pt)[$C_V / T$ ($"J m"^(-3) "K"^(-2)$)])
}))

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$Theta_D approx 38 thin "K"$, $E_F approx 1.45 thin "eV"$, $v_F approx 7.1 times 10^5 thin "m/s"$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$Theta_D approx 76 thin "K"$, $E_F approx 2.90 thin "eV"$, $v_F approx 1.0 times 10^6 thin "m/s"$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$Theta_D approx 120 thin "K"$, $E_F approx 1.45 thin "eV"$, $v_F approx 1.4 times 10^6 thin "m/s"$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$Theta_D approx 38 thin "K"$, $E_F approx 5.08 thin "eV"$, $v_F approx 1.3 times 10^6 thin "m/s"$

#expl_page(include "../explanations/ssp_exam_34.typ")
#formulae_page(include "../formulae/ssp_exam_34.typ")
#steps_page(include "../solution_steps/ssp_exam_34.typ")
#prereq_page(include "../prerequisites/ssp_exam_34.typ")
