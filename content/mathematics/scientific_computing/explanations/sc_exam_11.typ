#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Computing the empirical order from successive halvings of $h$:
$ p = (log(e_h / e_(h/2))) / (log 2) = (log(8.3383 times 10^(-3) / (2.0765 times 10^(-3)))) / (log 2) approx 2.01, $
and between $h = 0.05$ and $h = 0.025$, $p approx 2.00$. When $h$ is halved, the maximum error drops by a factor of $4$.

The method retains full second-order accuracy because the interior five-point stencil has $cal(O)(h^2)$ truncation error and the centered ghost-point approximation $(u_(1,j) - u_(-1,j))/(2 h) = q(y_j)$ is also second-order accurate (so the substituted boundary equation preserves $cal(O)(h^2)$ accuracy in the solution). Loss of symmetry alone does not reduce convergence order.
