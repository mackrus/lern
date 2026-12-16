#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Using Euler's identity $e^(i pi) = -1$, the bcc structure factor simplifies to:
$ F_(h k l) = f [1 + (-1)^(h + k + l)] = cases(2 f & "if" h + k + l "is even", 0 & "if" h + k + l "is odd.") $

Checking the sum $h + k + l$ for each candidate reflection:
- $(110)$: $1 + 1 + 0 = 2$ (even $->$ allowed)
- $(200)$: $2 + 0 + 0 = 2$ (even $->$ allowed)
- $(211)$: $2 + 1 + 1 = 4$ (even $->$ allowed)
- $(210)$: $2 + 1 + 0 = 3$ (odd $->$ $F_(210) = 0$, *systematically absent*).
