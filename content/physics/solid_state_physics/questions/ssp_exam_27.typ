#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

The figure shows the electron concentration $n$ as a function of $1000 / T$ for an $n$-doped semiconductor. Estimate the doping concentration $N_D$ from the graph.

#align(center, box(width: 245pt, height: 185pt, {
  place(top + left, rect(width: 185pt, height: 130pt), dx: 42pt, dy: 15pt)
  place(top + left, line(start: (42pt, 15.0pt), end: (47pt, 15.0pt), stroke: 0.9pt + black))
  place(top + left, dx: 12pt, dy: 9.0pt, text(size: 8.5pt)[$10^(18)$])
  place(top + left, line(start: (42pt, 36.7pt), end: (47pt, 36.7pt), stroke: 0.9pt + black))
  place(top + left, dx: 12pt, dy: 30.7pt, text(size: 8.5pt)[$10^(17)$])
  place(top + left, line(start: (42pt, 58.3pt), end: (47pt, 58.3pt), stroke: 0.9pt + black))
  place(top + left, dx: 12pt, dy: 52.3pt, text(size: 8.5pt)[$10^(16)$])
  place(top + left, line(start: (42pt, 80.0pt), end: (47pt, 80.0pt), stroke: 0.9pt + black))
  place(top + left, dx: 12pt, dy: 74.0pt, text(size: 8.5pt)[$10^(15)$])
  place(top + left, line(start: (42pt, 101.7pt), end: (47pt, 101.7pt), stroke: 0.9pt + black))
  place(top + left, dx: 12pt, dy: 95.7pt, text(size: 8.5pt)[$10^(14)$])
  place(top + left, line(start: (42pt, 123.4pt), end: (47pt, 123.4pt), stroke: 0.9pt + black))
  place(top + left, dx: 12pt, dy: 117.4pt, text(size: 8.5pt)[$10^(13)$])
  place(top + left, line(start: (42pt, 145.0pt), end: (47pt, 145.0pt), stroke: 0.9pt + black))
  place(top + left, dx: 12pt, dy: 139.0pt, text(size: 8.5pt)[$10^(12)$])
  place(top + left, line(start: (42.0pt, 145pt), end: (42.0pt, 140pt), stroke: 0.9pt + black))
  place(top + left, dx: 37.0pt, dy: 149pt, text(size: 8.5pt)[0])
  place(top + left, line(start: (103.7pt, 145pt), end: (103.7pt, 140pt), stroke: 0.9pt + black))
  place(top + left, dx: 98.7pt, dy: 149pt, text(size: 8.5pt)[10])
  place(top + left, line(start: (165.3pt, 145pt), end: (165.3pt, 140pt), stroke: 0.9pt + black))
  place(top + left, dx: 160.3pt, dy: 149pt, text(size: 8.5pt)[20])
  place(top + left, line(start: (227.0pt, 145pt), end: (227.0pt, 140pt), stroke: 0.9pt + black))
  place(top + left, dx: 222.0pt, dy: 149pt, text(size: 8.5pt)[30])
  place(top + left, line(start: (42pt, 58.3pt), end: (227pt, 58.3pt), stroke: (paint: gray, thickness: 0.7pt, dash: "dashed")))
  place(top + left, line(start: (45.00pt, 16.00pt), end: (48.00pt, 30.00pt), stroke: 1.8pt + rgb("#dc2626")))
  place(top + left, line(start: (48.00pt, 30.00pt), end: (52.00pt, 48.00pt), stroke: 1.8pt + rgb("#dc2626")))
  place(top + left, line(start: (52.00pt, 48.00pt), end: (56.00pt, 58.30pt), stroke: 1.8pt + rgb("#dc2626")))
  place(top + left, line(start: (56.00pt, 58.30pt), end: (75.00pt, 58.30pt), stroke: 1.8pt + rgb("#dc2626")))
  place(top + left, line(start: (75.00pt, 58.30pt), end: (95.00pt, 58.30pt), stroke: 1.8pt + rgb("#dc2626")))
  place(top + left, line(start: (95.00pt, 58.30pt), end: (110.00pt, 62.00pt), stroke: 1.8pt + rgb("#dc2626")))
  place(top + left, line(start: (110.00pt, 62.00pt), end: (130.00pt, 72.00pt), stroke: 1.8pt + rgb("#dc2626")))
  place(top + left, line(start: (130.00pt, 72.00pt), end: (155.00pt, 86.00pt), stroke: 1.8pt + rgb("#dc2626")))
  place(top + left, line(start: (155.00pt, 86.00pt), end: (180.00pt, 103.00pt), stroke: 1.8pt + rgb("#dc2626")))
  place(top + left, line(start: (180.00pt, 103.00pt), end: (205.00pt, 121.00pt), stroke: 1.8pt + rgb("#dc2626")))
  place(top + left, line(start: (205.00pt, 121.00pt), end: (225.00pt, 140.00pt), stroke: 1.8pt + rgb("#dc2626")))
  place(top + left, dx: 95pt, dy: 165pt, text(size: 9.5pt)[$1000 / T$ ($"K"^(-1)$)])
  place(top + left, dx: 2pt, dy: 3pt, text(size: 8.5pt)[$n$ ($"cm"^(-3)$)])
  place(top + left, dx: 64pt, dy: 43pt, text(size: 8.5pt)[exhaustion])
}))

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$10^(14) thin "cm"^(-3)$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$10^(15) thin "cm"^(-3)$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$10^(16) thin "cm"^(-3)$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$10^(17) thin "cm"^(-3)$

#expl_page(include "../explanations/ssp_exam_27.typ")
#formulae_page(include "../formulae/ssp_exam_27.typ")
#steps_page(include "../solution_steps/ssp_exam_27.typ")
#prereq_page(include "../prerequisites/ssp_exam_27.typ")
