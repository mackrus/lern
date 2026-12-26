#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

The figure below shows the electrical conductivity of an $n$-doped semiconductor (silicon, with electron mobility $mu_e = 0.14 thin "m"^2 "V"^(-1) "s"^(-1)$ at $300 thin "K"$) as a function of $1000 / T$. Point A on the exhaustion plateau has $log_(10) sigma = 2$ ($1 / T = 1.2 times 10^(-3) thin "K"^(-1)$), and point B on the intrinsic branch has $log_(10) sigma = 4$ ($1 / T = 0.75 times 10^(-3) thin "K"^(-1)$). Determine the donor doping concentration $N_D$ from the exhaustion plateau.

#align(center, box(width: 245pt, height: 185pt, {
  place(top + left, rect(width: 185pt, height: 126pt), dx: 42pt, dy: 18pt)
  place(top + left, line(start: (42pt, 18pt), end: (47pt, 18pt), stroke: 0.9pt + black))
  place(top + left, dx: 24pt, dy: 12pt, text(size: 8.5pt)[4])
  place(top + left, line(start: (42pt, 60pt), end: (47pt, 60pt), stroke: 0.9pt + black))
  place(top + left, dx: 24pt, dy: 54pt, text(size: 8.5pt)[2])
  place(top + left, line(start: (42pt, 102pt), end: (47pt, 102pt), stroke: 0.9pt + black))
  place(top + left, dx: 24pt, dy: 96pt, text(size: 8.5pt)[0])
  place(top + left, line(start: (42pt, 144pt), end: (47pt, 144pt), stroke: 0.9pt + black))
  place(top + left, dx: 24pt, dy: 138pt, text(size: 8.5pt)[-2])
  place(top + left, line(start: (42.0pt, 144pt), end: (42.0pt, 139pt), stroke: 0.9pt + black))
  place(top + left, dx: 37.0pt, dy: 148pt, text(size: 8.5pt)[0])
  place(top + left, line(start: (72.8pt, 144pt), end: (72.8pt, 139pt), stroke: 0.9pt + black))
  place(top + left, dx: 67.8pt, dy: 148pt, text(size: 8.5pt)[5])
  place(top + left, line(start: (103.7pt, 144pt), end: (103.7pt, 139pt), stroke: 0.9pt + black))
  place(top + left, dx: 98.7pt, dy: 148pt, text(size: 8.5pt)[10])
  place(top + left, line(start: (134.5pt, 144pt), end: (134.5pt, 139pt), stroke: 0.9pt + black))
  place(top + left, dx: 129.5pt, dy: 148pt, text(size: 8.5pt)[15])
  place(top + left, line(start: (165.3pt, 144pt), end: (165.3pt, 139pt), stroke: 0.9pt + black))
  place(top + left, dx: 160.3pt, dy: 148pt, text(size: 8.5pt)[20])
  place(top + left, line(start: (196.2pt, 144pt), end: (196.2pt, 139pt), stroke: 0.9pt + black))
  place(top + left, dx: 191.2pt, dy: 148pt, text(size: 8.5pt)[25])
  place(top + left, line(start: (227.0pt, 144pt), end: (227.0pt, 139pt), stroke: 0.9pt + black))
  place(top + left, dx: 222.0pt, dy: 148pt, text(size: 8.5pt)[30])
  place(top + left, line(start: (46.63pt, 18.00pt), end: (49.40pt, 60.00pt), stroke: 1.8pt + rgb("#1d4ed8")))
  place(top + left, line(start: (49.40pt, 60.00pt), end: (69.75pt, 60.00pt), stroke: 1.8pt + rgb("#1d4ed8")))
  place(top + left, line(start: (69.75pt, 60.00pt), end: (91.34pt, 62.00pt), stroke: 1.8pt + rgb("#1d4ed8")))
  place(top + left, line(start: (91.34pt, 62.00pt), end: (116.00pt, 69.00pt), stroke: 1.8pt + rgb("#1d4ed8")))
  place(top + left, line(start: (116.00pt, 69.00pt), end: (153.01pt, 84.00pt), stroke: 1.8pt + rgb("#1d4ed8")))
  place(top + left, line(start: (153.01pt, 84.00pt), end: (190.01pt, 102.00pt), stroke: 1.8pt + rgb("#1d4ed8")))
  place(top + left, line(start: (190.01pt, 102.00pt), end: (220.84pt, 118.00pt), stroke: 1.8pt + rgb("#1d4ed8")))
  place(top + left, dx: 44.4pt, dy: 15.8pt, circle(radius: 2.2pt, fill: rgb("#dc2626")))
  place(top + left, dx: 47.2pt, dy: 57.8pt, circle(radius: 2.2pt, fill: rgb("#dc2626")))
  place(top + left, dx: 48pt, dy: 8pt, text(size: 8.5pt, weight: "bold", fill: rgb("#dc2626"))[B])
  place(top + left, dx: 51pt, dy: 64pt, text(size: 8.5pt, weight: "bold", fill: rgb("#dc2626"))[A])
  place(top + left, line(start: (62.5pt, 18pt), end: (62.5pt, 23pt), stroke: 0.9pt + black))
  place(top + left, dx: 54.5pt, dy: 6pt, text(size: 7.5pt)[300 K])
  place(top + left, dx: 95pt, dy: 164pt, text(size: 9.5pt)[$1000 / T$ ($"K"^(-1)$)])
  place(top + left, dx: 2pt, dy: 4pt, text(size: 8.5pt)[$log_(10) sigma$ ($"S/m"$)])
}))

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$4.46 times 10^(19) thin "m"^(-3)$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$4.46 times 10^(20) thin "m"^(-3)$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$4.46 times 10^(21) thin "m"^(-3)$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$1.00 times 10^(22) thin "m"^(-3)$

#expl_page(include "../explanations/ssp_exam_43.typ")
#formulae_page(include "../formulae/ssp_exam_43.typ")
#steps_page(include "../solution_steps/ssp_exam_43.typ")
#prereq_page(include "../prerequisites/ssp_exam_43.typ")
