# 7. Multi-trait selection and breeding objectives

*Goal: turn a profit goal into index weights and predict the change in every trait.*

## Objective first, criteria second

- **Breeding objective** $H = v'g$: the traits you want to change, weighted by economic value $v$.
- **Selection index** $I = b'x$: what you can measure.

The two lists need not match. You may want feed efficiency and measure weight and fat.

```math
b = P^{-1}Gv, \qquad R_H = i\,\sigma_I,\qquad \Delta g' = \frac{i\, b'G}{\sigma_I},\qquad r_{IH}=\frac{\sigma_I}{\sigma_H}
```

$P$ is the (co)variance of the criteria, and $G$ the covariance of criteria with objective traits. If you already have **multi-trait** EBVs for the objective traits, the best index is simply $I = v'\hat u$.

## Economic values

The economic value is the change in profit for one more unit of a trait **with all other traits held constant**. Derive it from a profit equation or bio-economic model. When traits are expressed at different times or by different numbers of descendants, use **discounted gene flow**.

## Correlated response

```math
CR_Y = i\,h_X h_Y r_g\,\sigma_{P_Y}
```

Selecting on X beats selecting on Y directly when $r_g h_X > h_Y$ at equal intensity. Measure an easy, heritable indicator if the genetic correlation is strong.

<!--viz:ellipse-->
![Response ellipse for two correlated traits](../img/ellipse.png)

**Look for this:** the ellipse is every response you can reach at a given intensity. Economic values pick the point on its edge. An unfavourable correlation tilts it, so improvement in both traits stays possible but is slower.

## Worked example

Yearling weight ($h^2=0.35$, $\sigma_P=20$ kg) and fat depth ($h^2=0.30$, $\sigma_P=1.5$ mm), $r_p=0.3$, $r_g=0.4$, economic values +\$1 per kg and −\$3 per mm. The parameters are illustrative. Per unit of selection intensity:

| Strategy | Weight (kg) | Fat (mm) | Value |
|---|---|---|---|
| Weight only | +7.00 | +0.19 | \$6.42 |
| Optimal index | +6.90 | +0.15 | **\$6.46** |
| Hold fat constant | +6.11 | 0.00 | \$6.11 |

The index weights are $b=(0.33, -0.50)$. Two lessons: the optimal index still lets fat rise, because fat is cheaper than the weight it would cost to stop it; and forcing fat to zero costs 5% of the value.

## Desired gains

If economic values are unclear, state the gains you want, $d$, and use $b = G^{-1}d$ (criteria and objective traits the same). Always convert back to the **implied economic values** and check that they make sense.

## Common mistakes

- Double counting: giving weight an economic value that already includes the feed cost you list separately.
- Weighting single-trait EBVs by $v$ as if they were multi-trait EBVs. They need extra regression.
- Independent culling levels: easy, but always less efficient than an index.

## Lab

[`R/07_selection_index.R`](../R/07_selection_index.R): change $r_g$ to −0.4 and watch the trade-off.

## Original material

- [Multi-trait selection](https://jvanderw.une.edu.au/Day2aMulti%20Trait.pdf) · [Exercises](https://jvanderw.une.edu.au/Day2Exercises.pdf) · [Answers](https://jvanderw.une.edu.au/Day%202%20exercises_answers.pdf) · [Formula sheet](https://jvanderw.une.edu.au/QG%20formulas.pdf) · [Index weights for single-trait EBVs](https://jvanderw.une.edu.au/Index%20weight%20for%20single%20traits%20EBVs%20in%20multiple%20trait%20indexesv4.pdf)
- 2026, Blasco: [Selection indices](https://jvanderw.une.edu.au/Selection%20Indices.pdf), [Problems](https://jvanderw.une.edu.au/Selection%20Indices%20Problems%20.pdf) · 2005: [Breeding objectives](https://jvanderw.une.edu.au/aabc_materials2005.htm)
- Spreadsheets: [mtindex.xlsm](https://jvanderw.une.edu.au/mtindex.xlsm) · [Desired gains](https://jvanderw.une.edu.au/mtindex_desgains10T.xls) · [Ellipse](https://jvanderw.une.edu.au/EllipseModule.xlsm)
