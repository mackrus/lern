#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Match the three hyperbolic PDE classes:
- (i) Linear advection with constant speed: $u_t + a u_x = 0$, $a = "const"$.
- (ii) Linear advection with variable speed: $u_t + a(x, t) u_x = 0$.
- (iii) Nonlinear conservation law: $u_t + F(u)_x = 0$, $F''(u) != 0$.

to the three characteristic-curve diagrams below:

#align(center, stack(dir: ltr, spacing: 18pt,
  box(width: 108pt, height: 90pt, { place(top + left, dx: 10pt, dy: 6pt, line(start: (0pt, 62pt), end: (0pt, 0pt), stroke: 0.8pt + black)); place(top + left, dx: 10pt, dy: 68pt, line(start: (0pt, 0pt), end: (84pt, 0pt), stroke: 0.8pt + black)); place(top + left, dx: 2pt, dy: 2pt, text(size: 9pt)[$t$]); place(top + left, dx: 96pt, dy: 64pt, text(size: 9pt)[$x$]); place(top + left, dx: 46pt, dy: 74pt, text(size: 11pt, weight: "bold")[A]); place(top + left, dx: 0pt, dy: 0pt, path(stroke: 0.9pt + rgb("#1d4ed8"), (14pt, 68pt), (16pt, 50pt), (21pt, 32pt), (29pt, 14pt), (39pt, 6pt))); place(top + left, dx: 0pt, dy: 0pt, path(stroke: 0.9pt + rgb("#1d4ed8"), (26pt, 68pt), (28pt, 50pt), (33pt, 32pt), (41pt, 14pt), (51pt, 6pt))); place(top + left, dx: 0pt, dy: 0pt, path(stroke: 0.9pt + rgb("#1d4ed8"), (38pt, 68pt), (40pt, 50pt), (45pt, 32pt), (53pt, 14pt), (63pt, 6pt))); place(top + left, dx: 0pt, dy: 0pt, path(stroke: 0.9pt + rgb("#1d4ed8"), (50pt, 68pt), (52pt, 50pt), (57pt, 32pt), (65pt, 14pt), (75pt, 6pt))); place(top + left, dx: 0pt, dy: 0pt, path(stroke: 0.9pt + rgb("#1d4ed8"), (62pt, 68pt), (64pt, 50pt), (69pt, 32pt), (77pt, 14pt), (87pt, 6pt))) }),
  box(width: 108pt, height: 90pt, { place(top + left, dx: 10pt, dy: 6pt, line(start: (0pt, 62pt), end: (0pt, 0pt), stroke: 0.8pt + black)); place(top + left, dx: 10pt, dy: 68pt, line(start: (0pt, 0pt), end: (84pt, 0pt), stroke: 0.8pt + black)); place(top + left, dx: 2pt, dy: 2pt, text(size: 9pt)[$t$]); place(top + left, dx: 96pt, dy: 64pt, text(size: 9pt)[$x$]); place(top + left, dx: 46pt, dy: 74pt, text(size: 11pt, weight: "bold")[B]); place(top + left, dx: 0pt, dy: 0pt, line(start: (16pt, 68pt), end: (72pt, 8pt), stroke: 0.9pt + rgb("#1d4ed8"))); place(top + left, dx: 0pt, dy: 0pt, line(start: (28pt, 68pt), end: (66pt, 8pt), stroke: 0.9pt + rgb("#1d4ed8"))); place(top + left, dx: 0pt, dy: 0pt, line(start: (40pt, 68pt), end: (60pt, 8pt), stroke: 0.9pt + rgb("#1d4ed8"))); place(top + left, dx: 0pt, dy: 0pt, line(start: (58pt, 68pt), end: (46pt, 8pt), stroke: 0.9pt + rgb("#1d4ed8"))); place(top + left, dx: 0pt, dy: 0pt, line(start: (72pt, 68pt), end: (34pt, 8pt), stroke: 0.9pt + rgb("#1d4ed8"))); place(top + left, dx: 0pt, dy: 0pt, line(start: (82pt, 68pt), end: (22pt, 8pt), stroke: 0.9pt + rgb("#1d4ed8"))) }),
  box(width: 108pt, height: 90pt, { place(top + left, dx: 10pt, dy: 6pt, line(start: (0pt, 62pt), end: (0pt, 0pt), stroke: 0.8pt + black)); place(top + left, dx: 10pt, dy: 68pt, line(start: (0pt, 0pt), end: (84pt, 0pt), stroke: 0.8pt + black)); place(top + left, dx: 2pt, dy: 2pt, text(size: 9pt)[$t$]); place(top + left, dx: 96pt, dy: 64pt, text(size: 9pt)[$x$]); place(top + left, dx: 46pt, dy: 74pt, text(size: 11pt, weight: "bold")[C]); place(top + left, dx: 0pt, dy: 0pt, line(start: (14pt, 68pt), end: (36pt, 8pt), stroke: 0.9pt + rgb("#1d4ed8"))); place(top + left, dx: 0pt, dy: 0pt, line(start: (27pt, 68pt), end: (49pt, 8pt), stroke: 0.9pt + rgb("#1d4ed8"))); place(top + left, dx: 0pt, dy: 0pt, line(start: (40pt, 68pt), end: (62pt, 8pt), stroke: 0.9pt + rgb("#1d4ed8"))); place(top + left, dx: 0pt, dy: 0pt, line(start: (53pt, 68pt), end: (75pt, 8pt), stroke: 0.9pt + rgb("#1d4ed8"))); place(top + left, dx: 0pt, dy: 0pt, line(start: (66pt, 68pt), end: (88pt, 8pt), stroke: 0.9pt + rgb("#1d4ed8"))) })
))

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
A: (i), B: (ii), C: (iii).

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
A: (ii), B: (iii), C: (i).

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
A: (iii), B: (i), C: (ii).

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
A: (ii), B: (i), C: (iii).

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
A: (i), B: (iii), C: (ii).

#expl_page(include "../explanations/sc_exam_32.typ")
#formulae_page(include "../formulae/sc_exam_32.typ")
#steps_page(include "../solution_steps/sc_exam_32.typ")
#prereq_page(include "../prerequisites/sc_exam_32.typ")
