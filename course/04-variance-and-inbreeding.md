# 4. Selection, variance and inbreeding

*Goal: explain why early gains are not sustained, and tell the two kinds of lost variance apart.*

## The Bulmer effect

Selected parents resemble each other, so variance **between families** falls. Selection creates negative linkage disequilibrium: good alleles at one locus sit with poor alleles at another. Mendelian sampling is untouched and renews variance each generation.

```math
\sigma^2_{A,t+1} = \underbrace{\tfrac12(1-k r^2_t)\,\sigma^2_{A,t}}_{\text{between families}} + \underbrace{\tfrac12\sigma^2_{A,0}(1-\bar F_t)}_{\text{Mendelian sampling}}, \qquad k = i(i-t)
```

<!--viz:bulmer-->
![Additive variance over generations with the Bulmer effect and inbreeding](../img/bulmer.png)

**Look for this:** nearly all the Bulmer loss arrives in two or three generations and then settles. The loss from inbreeding is slow but never stops.

## Worked example

Select the best 10% in both sexes, $h^2=0.5$, $\sigma^2_{A,0}=1$, so $k=0.83$.

| Generation | $\sigma^2_A$ | $h^2$ | Response |
|---|---|---|---|
| 0 | 1.000 | 0.500 | 1.241 |
| 1 | 0.792 | 0.442 | 1.039 |
| 2 | 0.751 | 0.429 | 0.996 |
| 5 | 0.739 | 0.425 | 0.984 |

Long-term response is 21% below the naive prediction. More accurate selection causes a *larger* Bulmer effect. If selection stops, most of this variance returns through recombination.

## Inbreeding

The inbreeding coefficient $F$ is the probability that two alleles at a locus are identical by descent. It equals half the relationship between the parents.

```math
\Delta F = \frac{1}{8N_m}+\frac{1}{8N_f} = \frac{1}{2N_e}, \qquad F_t = 1-(1-\Delta F)^t
```

| Males | Females | $N_e$ | $\Delta F$ per generation |
|---|---|---|---|
| 1 | 100 | 4 | 12.6% |
| 5 | 100 | 19 | 2.6% |
| 20 | 100 | 67 | 0.75% |
| 50 | 50 | 100 | 0.50% |

The rarer sex sets $N_e$. A common guide is $\Delta F$ below 1% per generation ($N_e \ge 50$). These formulas assume random selection. BLUP and strong selection co-select families, so real $\Delta F$ is higher.

## Two losses compared

| | Bulmer effect | Inbreeding (drift) |
|---|---|---|
| Cause | negative LD among selected parents | alleles lost by sampling |
| Speed | 2–3 generations | gradual |
| Reversible? | mostly, by recombination | no, needs mutation or migration |

## Selection leaves footprints

Strong selection also changes sequence patterns (2020 course). A sweep lowers diversity around the target and leaves long shared haplotypes. The **McDonald–Kreitman test** compares replacement and silent changes, within and between species. For the classic *Drosophila Adh* counts (7 and 17 fixed, 2 and 42 polymorphic), about 88% of the fixed replacement changes are inferred to be adaptive ($p=0.007$).

## Common mistakes

- Predicting ten generations of gain from the unselected $\sigma^2_A$.
- Confusing inbreeding *depression* (loss in the mean, needs dominance) with loss of variance.
- Comparing $F$ values that have different base populations.

## Lab

[`R/04_variance_inbreeding.R`](../R/04_variance_inbreeding.R): reproduce both tables and build a relationship matrix from a pedigree.

## Original material

- [Change of variance](https://jvanderw.une.edu.au/Day1cChangeofVariance.pdf) · [Inbreeding](https://jvanderw.une.edu.au/Day3bOCS.pdf) · 2014: [Variance](https://jvanderw.une.edu.au/2014Day1e%20Variance.pdf), [Inbreeding](https://jvanderw.une.edu.au/2014Day3b%20Inbreeding.pdf), [Genomics and inbreeding](https://jvanderw.une.edu.au/2014Day4bGenomicinformationandinbreeding.pdf)
- 2020: [The Search for Selection](https://jvanderw.une.edu.au/aabc_materials2020.htm) · Spreadsheet: [bulmer.xls](https://jvanderw.une.edu.au/bulmer.xls)
