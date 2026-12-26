#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Fit $C_V / T = gamma + beta T^2$ to each dataset (converting from $"kmol"^(-1)$ to $"mol"^(-1)$ by dividing by $1000$):

- *Series A ($"KCl"$, $r = 2$ ions per formula unit):*
  $ beta_A = 0.3049 thin "J kmol"^(-1) "K"^(-4) = 3.049 times 10^(-4) thin "J mol"^(-1) "K"^(-4). $
  Because one mole of $"KCl"$ contains $2 N_A$ oscillating ions ($r = 2$):
  $ C_V = r (12 pi^4) / 5 R (T / Theta_D)^3 arrow.r.double Theta_D ("KCl") = ((12 pi^4 times 2 R) / (5 times 3.049 times 10^(-4)))^(1 / 3) approx 234 thin "K". $

- *Series B ($"K"$, $r = 1$ atom per formula unit):*
  $ beta_B = 2.570 thin "J kmol"^(-1) "K"^(-4) = 2.570 times 10^(-3) thin "J mol"^(-1) "K"^(-4). $
  $ Theta_D ("K") = ((12 pi^4 R) / (5 times 2.570 times 10^(-3)))^(1 / 3) approx 91.1 thin "K". $

(Forgetting the factor $r = 2$ for $"KCl"$ would erroneously yield $185 thin "K"$.)
