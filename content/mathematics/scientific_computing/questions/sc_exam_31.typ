#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

The characteristic curves of a conservation law are shown in the $(x, t)$-plane below (vertical axis is time $t$, horizontal axis is space $x$).

#align(center, box(width: 196pt, height: 142pt, inset: (left: 16pt), { place(top + left, dx: 0pt, dy: 0pt, rect(width: 180pt, height: 115pt, stroke: 0.7pt + luma(90))); place(top + left, dx: -14pt, dy: -2pt, text(size: 8pt)[25]); place(top + left, dx: -14pt, dy: 28pt, text(size: 8pt)[15]); place(top + left, dx: -10pt, dy: 76pt, text(size: 8pt)[7]); place(top + left, dx: -10pt, dy: 108pt, text(size: 8pt)[0]); place(top + left, dx: -20pt, dy: 52pt, text(size: 9pt, weight: "bold")[$t$]); place(top + left, dx: -6pt, dy: 118pt, text(size: 8pt)[-30]); place(top + left, dx: 51pt, dy: 118pt, text(size: 8pt)[-10]); place(top + left, dx: 87pt, dy: 118pt, text(size: 8pt)[0]); place(top + left, dx: 116pt, dy: 118pt, text(size: 8pt)[10]); place(top + left, dx: 172pt, dy: 118pt, text(size: 8pt)[30]); place(top + left, dx: 88pt, dy: 130pt, text(size: 9pt, weight: "bold")[$x$]); place(top + left, dx: 0pt, dy: 0pt, line(start: (6.0pt, 115.0pt), end: (39.8pt, 0.0pt), stroke: 0.5pt + luma(60))); place(top + left, dx: 0pt, dy: 0pt, line(start: (18.0pt, 115.0pt), end: (49.5pt, 2.1pt), stroke: 0.5pt + luma(60))); place(top + left, dx: 0pt, dy: 0pt, line(start: (30.0pt, 115.0pt), end: (49.5pt, 35.5pt), stroke: 0.5pt + luma(60))); place(top + left, dx: 0pt, dy: 0pt, line(start: (42.0pt, 115.0pt), end: (49.5pt, 69.0pt), stroke: 0.5pt + luma(60))); place(top + left, dx: 0pt, dy: 0pt, line(start: (54.0pt, 115.0pt), end: (49.5pt, 102.5pt), stroke: 0.5pt + luma(60))); place(top + left, dx: 0pt, dy: 0pt, line(start: (66.0pt, 115.0pt), end: (59.0pt, 82.8pt), stroke: 0.5pt + luma(60))); place(top + left, dx: 0pt, dy: 0pt, line(start: (75.0pt, 115.0pt), end: (57.6pt, 70.4pt), stroke: 0.5pt + luma(60))); place(top + left, dx: 0pt, dy: 0pt, line(start: (84.0pt, 115.0pt), end: (56.2pt, 58.0pt), stroke: 0.5pt + luma(60))); place(top + left, dx: 0pt, dy: 0pt, line(start: (93.0pt, 115.0pt), end: (54.7pt, 45.5pt), stroke: 0.5pt + luma(60))); place(top + left, dx: 0pt, dy: 0pt, line(start: (102.0pt, 115.0pt), end: (53.3pt, 33.1pt), stroke: 0.5pt + luma(60))); place(top + left, dx: 0pt, dy: 0pt, line(start: (114.0pt, 115.0pt), end: (51.4pt, 16.6pt), stroke: 0.5pt + luma(60))); place(top + left, dx: 0pt, dy: 0pt, line(start: (126.0pt, 115.0pt), end: (136.5pt, 0.0pt), stroke: 0.5pt + luma(60))); place(top + left, dx: 0pt, dy: 0pt, line(start: (138.0pt, 115.0pt), end: (148.5pt, 0.0pt), stroke: 0.5pt + luma(60))); place(top + left, dx: 0pt, dy: 0pt, line(start: (150.0pt, 115.0pt), end: (160.5pt, 0.0pt), stroke: 0.5pt + luma(60))); place(top + left, dx: 0pt, dy: 0pt, line(start: (162.0pt, 115.0pt), end: (172.5pt, 0.0pt), stroke: 0.5pt + luma(60))); place(top + left, dx: 0pt, dy: 0pt, line(start: (174.0pt, 115.0pt), end: (180.0pt, 0.0pt), stroke: 0.5pt + luma(60))); place(top + left, dx: 0pt, dy: 0pt, path(stroke: 2.0pt + black, (60.0pt, 82.8pt), (55.2pt, 64.4pt), (51.6pt, 46.0pt), (49.2pt, 27.6pt), (48.6pt, 0.0pt))) }))

Which statement is correct?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
A rarefaction wave develops at approximately $t = 7$ and $x = -10$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
A shock forms at approximately $t = 7$ and $x = -10$ and propagates to the right.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
A shock forms at approximately $t = 7$ and $x = -10$. The shock initially moves to the left and eventually becomes stationary.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
A shock forms immediately at approximately $x = 10$ and propagates to the right.

#expl_page(include "../explanations/sc_exam_31.typ")
#formulae_page(include "../formulae/sc_exam_31.typ")
#steps_page(include "../solution_steps/sc_exam_31.typ")
#prereq_page(include "../prerequisites/sc_exam_31.typ")
