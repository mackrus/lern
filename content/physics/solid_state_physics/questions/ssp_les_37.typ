#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

The schematic band structure of $"CsPbBr"_3$ is shown below. Is the band gap direct or indirect, and what is its approximate magnitude $E_g$?

#align(center, box(width: 240pt, height: 170pt, {
  place(top + left, rect(width: 180pt, height: 120pt), dx: 35pt, dy: 25pt)
  place(top + left, line(start: (35pt, 125pt), end: (40pt, 125pt), stroke: 0.9pt + black))
  place(top + left, dx: 20pt, dy: 120pt, text(size: 8pt)[0])
  place(top + left, line(start: (35pt, 85pt), end: (40pt, 85pt), stroke: 0.9pt + black))
  place(top + left, dx: 20pt, dy: 80pt, text(size: 8pt)[2])
  place(top + left, line(start: (35pt, 45pt), end: (40pt, 45pt), stroke: 0.9pt + black))
  place(top + left, dx: 20pt, dy: 40pt, text(size: 8pt)[4])
  place(top + left, line(start: (35.00pt, 141.00pt), end: (80.00pt, 127.00pt), stroke: 1.7pt + rgb("#475569")))
  place(top + left, line(start: (80.00pt, 127.00pt), end: (125.00pt, 139.00pt), stroke: 1.7pt + rgb("#475569")))
  place(top + left, line(start: (125.00pt, 139.00pt), end: (170.00pt, 135.00pt), stroke: 1.7pt + rgb("#475569")))
  place(top + left, line(start: (170.00pt, 135.00pt), end: (215.00pt, 127.00pt), stroke: 1.7pt + rgb("#475569")))
  place(top + left, line(start: (35.00pt, 59.00pt), end: (80.00pt, 77.00pt), stroke: 1.7pt + rgb("#1d4ed8")))
  place(top + left, line(start: (80.00pt, 77.00pt), end: (125.00pt, 63.00pt), stroke: 1.7pt + rgb("#1d4ed8")))
  place(top + left, line(start: (125.00pt, 63.00pt), end: (170.00pt, 69.00pt), stroke: 1.7pt + rgb("#1d4ed8")))
  place(top + left, line(start: (170.00pt, 69.00pt), end: (215.00pt, 77.00pt), stroke: 1.7pt + rgb("#1d4ed8")))
  place(top + left, dx: 218pt, dy: 72.0pt, text(size: 8.5pt, fill: rgb("#1d4ed8"))[$E_C$])
  place(top + left, dx: 218pt, dy: 122.0pt, text(size: 8.5pt, fill: rgb("#475569"))[$E_V$])
  place(top + left, dx: 32pt, dy: 149pt, text(size: 8pt)[R])
  place(top + left, dx: 76pt, dy: 149pt, text(size: 8pt)[$Gamma$])
  place(top + left, dx: 121pt, dy: 149pt, text(size: 8pt)[X])
  place(top + left, dx: 165pt, dy: 149pt, text(size: 8pt)[M])
  place(top + left, dx: 211pt, dy: 149pt, text(size: 8pt)[$Gamma$])
  place(top + left, dx: 2pt, dy: 8pt, text(size: 8.5pt)[Energy [eV]])
}))

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Direct band gap at $Gamma$, $E_g approx 2.5 thin "eV"$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Indirect band gap ($Gamma arrow.r R$), $E_g approx 2.5 thin "eV"$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Direct band gap at $X$, $E_g approx 3.8 thin "eV"$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Indirect band gap ($X arrow.r M$), $E_g approx 1.1 thin "eV"$

#expl_page(include "../explanations/ssp_les_37.typ")
#formulae_page(include "../formulae/ssp_les_37.typ")
#steps_page(include "../solution_steps/ssp_les_37.typ")
#prereq_page(include "../prerequisites/ssp_les_37.typ")
