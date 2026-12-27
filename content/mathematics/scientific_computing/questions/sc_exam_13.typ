#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Which computational stencil represents the leapfrog scheme for the heat equation $u_t = kappa u_(x x)$, where the red dot denotes the unknown value $u_j^(n+1)$ and the blue dots denote the values used to compute it?

#align(center, stack(dir: ltr, spacing: 14pt,
  box(width: 108pt, height: 110pt, { place(top + left, dx: 28pt, dy: 12pt, line(length: 60pt, stroke: 0.6pt + luma(190))); place(top + left, dx: 28pt, dy: 40pt, line(length: 60pt, stroke: 0.6pt + luma(190))); place(top + left, dx: 28pt, dy: 68pt, line(length: 60pt, stroke: 0.6pt + luma(190))); place(top + left, dx: 28pt, dy: 12pt, line(start: (0pt, 0pt), end: (0pt, 56pt), stroke: 0.6pt + luma(190))); place(top + left, dx: 58pt, dy: 12pt, line(start: (0pt, 0pt), end: (0pt, 56pt), stroke: 0.6pt + luma(190))); place(top + left, dx: 88pt, dy: 12pt, line(start: (0pt, 0pt), end: (0pt, 56pt), stroke: 0.6pt + luma(190))); place(top + left, dx: 0pt, dy: 6pt, text(size: 10pt)[$n+1$]); place(top + left, dx: 12pt, dy: 34pt, text(size: 10pt)[$n$]); place(top + left, dx: 0pt, dy: 62pt, text(size: 10pt)[$n-1$]); place(top + left, dx: 16pt, dy: 78pt, text(size: 9pt)[$j-1$]); place(top + left, dx: 55pt, dy: 78pt, text(size: 9pt)[$j$]); place(top + left, dx: 76pt, dy: 78pt, text(size: 9pt)[$j+1$]); place(top + left, dx: 58pt - 4pt, dy: 12pt - 4pt, circle(radius: 4pt, fill: rgb("#d62828"))); place(top + left, dx: 28pt - 4pt, dy: 40pt - 4pt, circle(radius: 4pt, fill: rgb("#1d4ed8"))); place(top + left, dx: 58pt - 4pt, dy: 40pt - 4pt, circle(radius: 4pt, fill: rgb("#1d4ed8"))); place(top + left, dx: 88pt - 4pt, dy: 40pt - 4pt, circle(radius: 4pt, fill: rgb("#1d4ed8"))); place(top + left, dx: 49pt, dy: 94pt, text(size: 11pt, weight: "bold")[(A)]) }),
  box(width: 108pt, height: 110pt, { place(top + left, dx: 28pt, dy: 12pt, line(length: 60pt, stroke: 0.6pt + luma(190))); place(top + left, dx: 28pt, dy: 40pt, line(length: 60pt, stroke: 0.6pt + luma(190))); place(top + left, dx: 28pt, dy: 68pt, line(length: 60pt, stroke: 0.6pt + luma(190))); place(top + left, dx: 28pt, dy: 12pt, line(start: (0pt, 0pt), end: (0pt, 56pt), stroke: 0.6pt + luma(190))); place(top + left, dx: 58pt, dy: 12pt, line(start: (0pt, 0pt), end: (0pt, 56pt), stroke: 0.6pt + luma(190))); place(top + left, dx: 88pt, dy: 12pt, line(start: (0pt, 0pt), end: (0pt, 56pt), stroke: 0.6pt + luma(190))); place(top + left, dx: 0pt, dy: 6pt, text(size: 10pt)[$n+1$]); place(top + left, dx: 12pt, dy: 34pt, text(size: 10pt)[$n$]); place(top + left, dx: 0pt, dy: 62pt, text(size: 10pt)[$n-1$]); place(top + left, dx: 16pt, dy: 78pt, text(size: 9pt)[$j-1$]); place(top + left, dx: 55pt, dy: 78pt, text(size: 9pt)[$j$]); place(top + left, dx: 76pt, dy: 78pt, text(size: 9pt)[$j+1$]); place(top + left, dx: 58pt - 4pt, dy: 12pt - 4pt, circle(radius: 4pt, fill: rgb("#d62828"))); place(top + left, dx: 28pt - 4pt, dy: 40pt - 4pt, circle(radius: 4pt, fill: rgb("#1d4ed8"))); place(top + left, dx: 88pt - 4pt, dy: 40pt - 4pt, circle(radius: 4pt, fill: rgb("#1d4ed8"))); place(top + left, dx: 58pt - 4pt, dy: 68pt - 4pt, circle(radius: 4pt, fill: rgb("#1d4ed8"))); place(top + left, dx: 49pt, dy: 94pt, text(size: 11pt, weight: "bold")[(B)]) }),
  box(width: 108pt, height: 110pt, { place(top + left, dx: 28pt, dy: 12pt, line(length: 60pt, stroke: 0.6pt + luma(190))); place(top + left, dx: 28pt, dy: 40pt, line(length: 60pt, stroke: 0.6pt + luma(190))); place(top + left, dx: 28pt, dy: 68pt, line(length: 60pt, stroke: 0.6pt + luma(190))); place(top + left, dx: 28pt, dy: 12pt, line(start: (0pt, 0pt), end: (0pt, 56pt), stroke: 0.6pt + luma(190))); place(top + left, dx: 58pt, dy: 12pt, line(start: (0pt, 0pt), end: (0pt, 56pt), stroke: 0.6pt + luma(190))); place(top + left, dx: 88pt, dy: 12pt, line(start: (0pt, 0pt), end: (0pt, 56pt), stroke: 0.6pt + luma(190))); place(top + left, dx: 0pt, dy: 6pt, text(size: 10pt)[$n+1$]); place(top + left, dx: 12pt, dy: 34pt, text(size: 10pt)[$n$]); place(top + left, dx: 0pt, dy: 62pt, text(size: 10pt)[$n-1$]); place(top + left, dx: 16pt, dy: 78pt, text(size: 9pt)[$j-1$]); place(top + left, dx: 55pt, dy: 78pt, text(size: 9pt)[$j$]); place(top + left, dx: 76pt, dy: 78pt, text(size: 9pt)[$j+1$]); place(top + left, dx: 58pt - 4pt, dy: 12pt - 4pt, circle(radius: 4pt, fill: rgb("#d62828"))); place(top + left, dx: 28pt - 4pt, dy: 40pt - 4pt, circle(radius: 4pt, fill: rgb("#1d4ed8"))); place(top + left, dx: 58pt - 4pt, dy: 40pt - 4pt, circle(radius: 4pt, fill: rgb("#1d4ed8"))); place(top + left, dx: 88pt - 4pt, dy: 40pt - 4pt, circle(radius: 4pt, fill: rgb("#1d4ed8"))); place(top + left, dx: 58pt - 4pt, dy: 68pt - 4pt, circle(radius: 4pt, fill: rgb("#1d4ed8"))); place(top + left, dx: 49pt, dy: 94pt, text(size: 11pt, weight: "bold")[(C)]) }),
  box(width: 108pt, height: 110pt, { place(top + left, dx: 28pt, dy: 12pt, line(length: 60pt, stroke: 0.6pt + luma(190))); place(top + left, dx: 28pt, dy: 40pt, line(length: 60pt, stroke: 0.6pt + luma(190))); place(top + left, dx: 28pt, dy: 68pt, line(length: 60pt, stroke: 0.6pt + luma(190))); place(top + left, dx: 28pt, dy: 12pt, line(start: (0pt, 0pt), end: (0pt, 56pt), stroke: 0.6pt + luma(190))); place(top + left, dx: 58pt, dy: 12pt, line(start: (0pt, 0pt), end: (0pt, 56pt), stroke: 0.6pt + luma(190))); place(top + left, dx: 88pt, dy: 12pt, line(start: (0pt, 0pt), end: (0pt, 56pt), stroke: 0.6pt + luma(190))); place(top + left, dx: 0pt, dy: 6pt, text(size: 10pt)[$n+1$]); place(top + left, dx: 12pt, dy: 34pt, text(size: 10pt)[$n$]); place(top + left, dx: 0pt, dy: 62pt, text(size: 10pt)[$n-1$]); place(top + left, dx: 16pt, dy: 78pt, text(size: 9pt)[$j-1$]); place(top + left, dx: 55pt, dy: 78pt, text(size: 9pt)[$j$]); place(top + left, dx: 76pt, dy: 78pt, text(size: 9pt)[$j+1$]); place(top + left, dx: 58pt - 4pt, dy: 12pt - 4pt, circle(radius: 4pt, fill: rgb("#d62828"))); place(top + left, dx: 58pt - 4pt, dy: 40pt - 4pt, circle(radius: 4pt, fill: rgb("#1d4ed8"))); place(top + left, dx: 28pt - 4pt, dy: 68pt - 4pt, circle(radius: 4pt, fill: rgb("#1d4ed8"))); place(top + left, dx: 58pt - 4pt, dy: 68pt - 4pt, circle(radius: 4pt, fill: rgb("#1d4ed8"))); place(top + left, dx: 88pt - 4pt, dy: 68pt - 4pt, circle(radius: 4pt, fill: rgb("#1d4ed8"))); place(top + left, dx: 49pt, dy: 94pt, text(size: 11pt, weight: "bold")[(D)]) })
))

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Stencil (A)

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Stencil (B)

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Stencil (C)

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Stencil (D)

#expl_page(include "../explanations/sc_exam_13.typ")
#formulae_page(include "../formulae/sc_exam_13.typ")
#steps_page(include "../solution_steps/sc_exam_13.typ")
#prereq_page(include "../prerequisites/sc_exam_13.typ")
