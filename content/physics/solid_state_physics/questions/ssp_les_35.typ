#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

The plot shows $ln(n / "cm"^(-3))$ versus $1 / T$ for intrinsic (black) and $n$-doped (blue) germanium. Using points A ($1 / T = 2.21 times 10^(-3) thin "K"^(-1)$, $ln n = 33.6$), B ($1 / T = 3.14 times 10^(-3) thin "K"^(-1)$, $ln n = 30.0$), C ($1 / T = 0.0833 thin "K"^(-1)$, $ln n = 30.9$), and D ($1 / T = 0.111 thin "K"^(-1)$, $ln n = 29.0$), determine the band gap $E_g$ and the donor ionization energy $E_d$.

#align(center, box(width: 245pt, height: 180pt, {
  place(top + left, line(start: (40pt, 145.0pt), end: (225pt, 145.0pt), stroke: 0.4pt + rgb("#cbd5e1")))
  place(top + left, dx: 20pt, dy: 140.0pt, text(size: 8pt)[28])
  place(top + left, line(start: (40pt, 114.0pt), end: (225pt, 114.0pt), stroke: 0.4pt + rgb("#cbd5e1")))
  place(top + left, dx: 20pt, dy: 109.0pt, text(size: 8pt)[30])
  place(top + left, line(start: (40pt, 83.0pt), end: (225pt, 83.0pt), stroke: 0.4pt + rgb("#cbd5e1")))
  place(top + left, dx: 20pt, dy: 78.0pt, text(size: 8pt)[32])
  place(top + left, line(start: (40pt, 52.0pt), end: (225pt, 52.0pt), stroke: 0.4pt + rgb("#cbd5e1")))
  place(top + left, dx: 20pt, dy: 47.0pt, text(size: 8pt)[34])
  place(top + left, line(start: (40pt, 21.0pt), end: (225pt, 21.0pt), stroke: 0.4pt + rgb("#cbd5e1")))
  place(top + left, dx: 20pt, dy: 16.0pt, text(size: 8pt)[36])
  place(top + left, dx: 32.0pt, dy: 149pt, text(size: 8pt)[0])
  place(top + left, dx: 93.7pt, dy: 149pt, text(size: 8pt)[0.04])
  place(top + left, dx: 155.3pt, dy: 149pt, text(size: 8pt)[0.08])
  place(top + left, dx: 217.0pt, dy: 149pt, text(size: 8pt)[0.12])
  place(top + left, rect(width: 185pt, height: 124pt), dx: 40pt, dy: 21pt)
  place(top + left, line(start: (42.78pt, 33.40pt), end: (43.41pt, 58.20pt), stroke: 1.7pt + black))
  place(top + left, line(start: (43.41pt, 58.20pt), end: (44.84pt, 114.00pt), stroke: 1.7pt + black))
  place(top + left, line(start: (44.84pt, 114.00pt), end: (45.55pt, 141.90pt), stroke: 1.7pt + black))
  place(top + left, line(start: (43.08pt, 83.00pt), end: (101.67pt, 83.00pt), stroke: 1.6pt + rgb("#1d4ed8")))
  place(top + left, line(start: (101.67pt, 83.00pt), end: (132.50pt, 86.10pt), stroke: 1.6pt + rgb("#1d4ed8")))
  place(top + left, line(start: (132.50pt, 86.10pt), end: (168.42pt, 100.05pt), stroke: 1.6pt + rgb("#1d4ed8")))
  place(top + left, line(start: (168.42pt, 100.05pt), end: (211.13pt, 129.50pt), stroke: 1.6pt + rgb("#1d4ed8")))
  place(top + left, line(start: (211.13pt, 129.50pt), end: (225.00pt, 139.57pt), stroke: 1.6pt + rgb("#1d4ed8")))
  place(top + left, dx: 41.2pt, dy: 56.0pt, circle(radius: 2.2pt, fill: rgb("#dc2626")))
  place(top + left, dx: 47.4pt, dy: 51.2pt, text(size: 8pt, weight: "bold", fill: rgb("#dc2626"))[A])
  place(top + left, dx: 42.6pt, dy: 111.8pt, circle(radius: 2.2pt, fill: rgb("#dc2626")))
  place(top + left, dx: 48.8pt, dy: 107.0pt, text(size: 8pt, weight: "bold", fill: rgb("#dc2626"))[B])
  place(top + left, dx: 166.2pt, dy: 97.9pt, circle(radius: 2.2pt, fill: rgb("#dc2626")))
  place(top + left, dx: 172.4pt, dy: 93.1pt, text(size: 8pt, weight: "bold", fill: rgb("#dc2626"))[C])
  place(top + left, dx: 208.9pt, dy: 127.3pt, circle(radius: 2.2pt, fill: rgb("#dc2626")))
  place(top + left, dx: 215.1pt, dy: 122.5pt, text(size: 8pt, weight: "bold", fill: rgb("#dc2626"))[D])
  place(top + left, dx: 100pt, dy: 164pt, text(size: 9pt)[$1 / T$ ($"K"^(-1)$)])
  place(top + left, dx: 2pt, dy: 5pt, text(size: 8pt)[$ln(n / "cm"^(-3))$])
}))

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$E_g approx 0.667 thin "eV"$, $E_d approx 0.0118 thin "eV"$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$E_g approx 0.334 thin "eV"$, $E_d approx 0.0236 thin "eV"$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$E_g approx 1.12 thin "eV"$, $E_d approx 0.045 thin "eV"$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$E_g approx 0.667 thin "eV"$, $E_d approx 0.045 thin "eV"$

#expl_page(include "../explanations/ssp_les_35.typ")
#formulae_page(include "../formulae/ssp_les_35.typ")
#steps_page(include "../solution_steps/ssp_les_35.typ")
#prereq_page(include "../prerequisites/ssp_les_35.typ")
