#set text(size: 20pt)
*Solution Steps Walkthrough:*

1. Compute $a_"Roe" (-2, 2)$ and apply the Roe flux formula (or upwind rule using the sign of $a_"Roe"$).
2. Find the sonic points where $F'(s) = 0$ and determine the sign of $F'(s)$ on each interval.
3. Split the integrals defining $F^+ (-2)$ and $F^- (2)$ carefully across the sonic points (watching integration orientation for $u < 0$).
4. Add $F(0) + F^+ (-2) + F^- (2)$.
