#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

The unknown nodes are $i = 0, 1, 2, 3$ and $j = 1, 2, 3$, giving $4 times 3 = 12$ unknowns. The $12 times 12$ block-tridiagonal matrix has diagonal blocks with first row $(5, -2, 0, 0)$ and second row $(-1, 5, -1, 0)$, so $A$ is *nonsymmetric*. However, every diagonal entry is $5 > 0$, all off-diagonal entries are $<= 0$, and in every row (including Neumann rows where $|-2| + |-1| + |-1| = 4 < 5$) the diagonal strictly dominates the sum of absolute off-diagonal entries. Hence $A$ is an M-matrix and the DMP holds unconditionally.
