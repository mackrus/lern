#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

The Lax equivalence theorem states that for a well-posed linear initial-value problem and a *consistent* linear finite difference approximation, convergence is equivalent to stability (in the appropriate norms):
$ "Consistency" + "Stability" arrow.l.r.double "Convergence". $
First-order consistency suffices for convergence (second order is not required), and refining the grid never fixes an unstable scheme.
