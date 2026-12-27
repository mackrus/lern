#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

The three plots below show numerical solutions of $u_t + a u_x = 0$ ($a > 0$) with a discontinuous box-pulse initial condition obtained using upwind, Lax–Friedrichs, and Lax–Wendroff at the same final time and grid parameters. The dashed line is the exact solution.

#align(center, stack(dir: ltr, spacing: 18pt,
  box(width: 106pt, height: 82pt, inset: (top: 12pt), { place(top + left, dx: 0pt, dy: 0pt, rect(width: 100pt, height: 66pt, stroke: 0.6pt + luma(140))); place(top + left, dx: 0pt, dy: 55pt, line(length: 100pt, stroke: 0.4pt + luma(210))); place(top + left, dx: 0pt, dy: 11pt, line(length: 100pt, stroke: 0.4pt + luma(210))); place(top + left, dx: 0pt, dy: 0pt, path(stroke: (paint: black, thickness: 0.9pt, dash: "dashed"), (0.0pt, 55.0pt), (50.0pt, 55.0pt), (50.0pt, 11.0pt), (80.0pt, 11.0pt), (80.0pt, 55.0pt), (100.0pt, 55.0pt))); place(top + left, dx: 34pt, dy: -13pt, text(size: 10pt, weight: "bold")[Plot A]); place(top + left, dx: 0pt, dy: 68pt, text(size: 8pt)[0]); place(top + left, dx: 45pt, dy: 68pt, text(size: 8pt)[0.5]); place(top + left, dx: 92pt, dy: 68pt, text(size: 8pt)[1]); place(top + left, dx: 0pt, dy: 0pt, path(stroke: 1.4pt + rgb("#1d4ed8"), (0.0pt, 55.0pt), (30.0pt, 55.0pt), (37.0pt, 52.4pt), (43.0pt, 42.7pt), (49.0pt, 27.7pt), (55.0pt, 16.3pt), (62.0pt, 11.9pt), (68.0pt, 11.9pt), (75.0pt, 17.2pt), (81.0pt, 29.5pt), (87.0pt, 43.6pt), (93.0pt, 52.8pt), (100.0pt, 55.0pt))) }),
  box(width: 106pt, height: 82pt, inset: (top: 12pt), { place(top + left, dx: 0pt, dy: 0pt, rect(width: 100pt, height: 66pt, stroke: 0.6pt + luma(140))); place(top + left, dx: 0pt, dy: 55pt, line(length: 100pt, stroke: 0.4pt + luma(210))); place(top + left, dx: 0pt, dy: 11pt, line(length: 100pt, stroke: 0.4pt + luma(210))); place(top + left, dx: 0pt, dy: 0pt, path(stroke: (paint: black, thickness: 0.9pt, dash: "dashed"), (0.0pt, 55.0pt), (50.0pt, 55.0pt), (50.0pt, 11.0pt), (80.0pt, 11.0pt), (80.0pt, 55.0pt), (100.0pt, 55.0pt))); place(top + left, dx: 34pt, dy: -13pt, text(size: 10pt, weight: "bold")[Plot B]); place(top + left, dx: 0pt, dy: 68pt, text(size: 8pt)[0]); place(top + left, dx: 45pt, dy: 68pt, text(size: 8pt)[0.5]); place(top + left, dx: 92pt, dy: 68pt, text(size: 8pt)[1]); place(top + left, dx: 0pt, dy: 0pt, path(stroke: 1.4pt + rgb("#1d4ed8"), (0.0pt, 55.0pt), (41.0pt, 55.0pt), (44.0pt, 56.8pt), (46.0pt, 51.9pt), (48.0pt, 61.2pt), (50.0pt, 35.2pt), (52.0pt, 10.1pt), (55.0pt, 11.4pt), (68.0pt, 11.0pt), (72.0pt, 8.4pt), (74.0pt, 13.2pt), (76.0pt, 6.6pt), (78.0pt, 11.9pt), (80.0pt, 30.8pt), (82.0pt, 54.1pt), (85.0pt, 55.0pt), (100.0pt, 55.0pt))) }),
  box(width: 106pt, height: 82pt, inset: (top: 12pt), { place(top + left, dx: 0pt, dy: 0pt, rect(width: 100pt, height: 66pt, stroke: 0.6pt + luma(140))); place(top + left, dx: 0pt, dy: 55pt, line(length: 100pt, stroke: 0.4pt + luma(210))); place(top + left, dx: 0pt, dy: 11pt, line(length: 100pt, stroke: 0.4pt + luma(210))); place(top + left, dx: 0pt, dy: 0pt, path(stroke: (paint: black, thickness: 0.9pt, dash: "dashed"), (0.0pt, 55.0pt), (50.0pt, 55.0pt), (50.0pt, 11.0pt), (80.0pt, 11.0pt), (80.0pt, 55.0pt), (100.0pt, 55.0pt))); place(top + left, dx: 34pt, dy: -13pt, text(size: 10pt, weight: "bold")[Plot C]); place(top + left, dx: 0pt, dy: 68pt, text(size: 8pt)[0]); place(top + left, dx: 45pt, dy: 68pt, text(size: 8pt)[0.5]); place(top + left, dx: 92pt, dy: 68pt, text(size: 8pt)[1]); place(top + left, dx: 0pt, dy: 0pt, path(stroke: 1.4pt + rgb("#1d4ed8"), (0.0pt, 55.0pt), (40.0pt, 55.0pt), (44.0pt, 51.5pt), (47.0pt, 40.9pt), (50.0pt, 25.1pt), (54.0pt, 13.6pt), (59.0pt, 11.0pt), (72.0pt, 11.0pt), (77.0pt, 14.5pt), (80.0pt, 26.0pt), (83.0pt, 41.8pt), (87.0pt, 52.4pt), (91.0pt, 55.0pt), (100.0pt, 55.0pt))) })
))

Which assignment is correct?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
A: Upwind, B: Lax–Friedrichs, C: Lax–Wendroff.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
A: Lax–Wendroff, B: Upwind, C: Lax–Friedrichs.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
A: Lax–Friedrichs, B: Lax–Wendroff, C: Upwind.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
A: Upwind, B: Lax–Wendroff, C: Lax–Friedrichs.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
A: Lax–Friedrichs, B: Upwind, C: Lax–Wendroff.

#expl_page(include "../explanations/sc_exam_29.typ")
#formulae_page(include "../formulae/sc_exam_29.typ")
#steps_page(include "../solution_steps/sc_exam_29.typ")
#prereq_page(include "../prerequisites/sc_exam_29.typ")
