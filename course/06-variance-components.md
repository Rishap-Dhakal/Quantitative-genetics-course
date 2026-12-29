# 6. Estimating variance components

*Goal: know what REML does, how sure you can be of $h^2$, and how to compare models.*

## The core idea

Relatives share genes in known proportions. If relatives are more alike than unrelated animals, the excess measures $\sigma^2_A$. In a half-sib design the variance between sires is $\sigma^2_s = \tfrac14\sigma^2_A$, so

```math
h^2 = \frac{4\sigma^2_s}{\sigma^2_s+\sigma^2_e}
```

| Method | Idea | Limitation |
|---|---|---|
| ANOVA | equate mean squares to expectations | balanced designs, can go negative |
| ML | maximise the full likelihood | biased down, ignores d.f. used by fixed effects |
| **REML** | likelihood of contrasts free of fixed effects | iterative |
| Bayesian | full posterior distribution | needs priors and sampling (module 8) |

REML divides by $n-1$ where ML divides by $n$: that is the intuition. With balanced data and positive estimates, REML equals ANOVA.

<!--viz:reml-->
![REML log-likelihood profile of heritability for a small and a large experiment](../img/reml.png)

**Look for this:** the peak is the estimate and the *width* is the uncertainty. With 20 sires the curve is so flat that very different heritabilities are plausible. The dashed line is 1.92 units below the peak, which marks an approximate 95% interval.

## Algorithms

**EM** is slow and stays in the parameter space. **Average information** (used by ASReml and AIREMLF90) is fast and gives standard errors, but it can step outside the space when a component is near zero.

## Worked example

60 sires with 12 progeny, simulated with true $h^2=0.40$. REML gives $\hat\sigma^2_s=0.131$, $\hat\sigma^2_e=0.808$, so $\hat h^2=0.56$ with standard error about 0.14. The estimate misses by more than a standard error, and nothing went wrong: 720 records is simply a small experiment for this job.

Test $\sigma^2_s=0$: the likelihood ratio is 42.5. Zero is on the **boundary** of the parameter space, so halve the $\chi^2_1$ tail probability. The effect is clearly there.

## Design

For a fixed number of records, choose family size near $4/h^2$ half sibs. More sires beats more progeny per sire once families are bigger than this.

## Beyond $I\sigma^2_e$

| Structure | Parameters | Typical use |
|---|---|---|
| Identity | 1 | independent errors |
| Diagonal | $t$ | different variance per site |
| AR1 ⊗ AR1 | 3 | rows and columns of a field trial |
| Factor analytic | $tk + t$ (less rotations) | many environments or traits |
| Unstructured | $t(t+1)/2$ | few traits |

In field trials, first model **global** trend, then **local** correlation (AR1 ⊗ AR1), then **extraneous** row and column effects, using a variogram to check. Compare nested models by likelihood ratio and others by AIC or BIC, always with the same fixed effects.

## Common mistakes

- Reporting $h^2$ without a standard error.
- Leaving out common environment, which then inflates $\sigma^2_A$.
- Treating a component fixed at the boundary as proof that it is zero.

## Lab

[`R/06_variance_components.R`](../R/06_variance_components.R): EM-REML in a few lines, checked against ANOVA.

## Original material

- Notes: [Variance components](https://jvanderw.une.edu.au/Estimation%20of%20Variance%20Components.pdf) · [Variance structures](https://jvanderw.une.edu.au/Chapter9.pdf) · [Mixed models with ASReml](https://jvanderw.une.edu.au/Chapter17.pdf)
- 2005, Gilmour: [ASReml course](https://jvanderw.une.edu.au/aabc_materials2005.htm) · 2024: [Field trial design](https://jvanderw.une.edu.au/Day4_02_Lect_ExptDesign.pdf), [Spatial variation](https://jvanderw.une.edu.au/Day4_03_Lect_SpatialVariation.pdf)
- Spreadsheet: [SE_GeneticParameters.xls](https://jvanderw.une.edu.au/SE_GeneticParameters.xls)
