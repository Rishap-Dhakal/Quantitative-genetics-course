# 12. Designing breeding programs

*Goal: put the pieces together and defend a design on gain, diversity and cost.*

## Work in this order

1. Breeding objective and economic values
2. What to measure, on whom, and when
3. Genetic evaluation
4. Selection and mating
5. Dissemination to commercial level
6. Evaluate: gain, inbreeding, cost, risk. Then go round again.

## Gain against diversity

Truncation selection picks the best EBVs, which often share parents. **Optimal contribution selection** chooses contributions $c$ to

```math
\max_c\; c'\hat u - \lambda\, c'Ac \qquad \text{subject to } \sum c_m=\tfrac12,\ \sum c_f=\tfrac12,\ c\ge0
```

$\tfrac12c'Ac$ is the average coancestry of the parents, which becomes the next generation's inbreeding. Slide $\lambda$ and you trace a frontier.

<!--viz:ocs-->
![Frontier of genetic merit against coancestry](../img/ocs.png)

**Look for this:** the curve is steep at first. Giving up a little merit removes a lot of coancestry.

## Worked example

The lab simulates ten generations, 500 candidates each, 50 dams, $h^2=0.3$, mass selection (average of 20 runs).

| Sires per generation | Gain (genetic s.d.) | Inbreeding |
|---|---|---|
| 2 | 7.3 | 0.49 |
| 5 | 8.1 | 0.27 |
| 10 | 7.8 | 0.18 |
| 25 | 7.3 | 0.10 |

Two sires give the highest intensity, yet by generation 10 they have gained *less* than five sires, because they used up their variance. Ten sires give up 3% of the best gain and carry a third less inbreeding.

## Gene flow

Track the share of genes from each age class with a transition matrix $Q$: $m_t = Qm_{t-1}$. It shows how long improvement takes to reach commercial animals and supports discounting. In the long run a new cohort contributes $1/(L_m+L_f)$ per year.

## Structures

| Structure | Typical of | Strength | Watch |
|---|---|---|---|
| Closed nucleus with multipliers | pigs, poultry | control, recording | genetic lag |
| Open nucleus | sheep, beef | intensity, diversity | recording quality |
| Progeny testing | older dairy schemes | accuracy | generation interval |
| Genomic young-sire scheme | dairy today | short interval | $\Delta F$ per year |
| Line development, then testing | crops | replication | cycle length |

In plants, separate **population improvement** (rapid recurrent genomic selection) from **product development** (testing lines).

## What genomic selection changes

It helps most where conventional selection is weak: sex-limited traits, traits measured late or after slaughter, disease, and low heritability. In dairy it cut the generation interval. In pigs and poultry the interval was already short, so the benefit is mostly accuracy. $\Delta F$ per generation can fall, because sibs are told apart, while $\Delta F$ per *year* rises. Set limits per year with care.

## Economics

Compare discounted benefits and costs. Gain is permanent and cumulative, so benefits build for decades while costs are immediate. **Two-stage selection** (cheap screen, then costly test) often gives most of the gain at a fraction of the price. A breeder captures only part of the value created, which is why market share matters.

## Simulate before you spend

Deterministic formulas are quick and show the levers. **Stochastic simulation** (AlphaSimR, QMSim) follows genomes through a scheme and captures changing variance, LD and drift. Replicate, change one factor at a time, and compare at equal cost.

For mating plans and other problems that have no neat solution, **evolutionary algorithms** such as differential evolution search widely: a trial solution is $x_a + F(x_b - x_c)$, and it survives if it is no worse than the one it replaces.

## Common mistakes

- Comparing schemes with different budgets.
- Optimising five-year gain in a program meant to last fifty.
- Solving inbreeding by mate allocation alone. Avoiding close matings delays it; only contributions change the long-term rate.

## Lab

[`R/12_breeding_program.R`](../R/12_breeding_program.R): simulation, optimal contributions and gene flow. It uses one combined constraint rather than one per sex, to keep the algebra short.

## Original material

- [Design overview](https://jvanderw.une.edu.au/Day3aDesignofBP.pdf) · [Optimising design](https://jvanderw.une.edu.au/Day3cOptBP.pdf) · [Economic evaluation](https://jvanderw.une.edu.au/Day3dEvaluationBP.pdf) · [Exercises](https://jvanderw.une.edu.au/Day3Exercises.pdf) · [Answers](https://jvanderw.une.edu.au/Day3Exercises_answers.pdf)
- 2014 (Dekkers, van der Werf): [Multi-stage selection](https://jvanderw.une.edu.au/2014Day3d%20Multiple-stage%20selection.pdf) · [Cost–benefit](https://jvanderw.une.edu.au/2014Day5aCostBenefit.pdf) · Species: [Dairy](https://jvanderw.une.edu.au/2014Day5fDairyJD.pdf), [Pigs and poultry](https://jvanderw.une.edu.au/2014Day5fPigs-poultry.pdf), [Sheep](https://jvanderw.une.edu.au/2014Day5fSheepAS.pdf)
- 2024: [Simulation](https://jvanderw.une.edu.au/02_Introduction_to_simulations.pdf) · [Program practices](https://jvanderw.une.edu.au/05_Breeding_program_practices.pdf) · 2006: [Graser, James, van der Werf](https://jvanderw.une.edu.au/aabc_materials2006.htm) · 2010: [Differential evolution](https://jvanderw.une.edu.au/Differential_Evolution.pdf)
- Spreadsheets: [gflow.xlsx](https://jvanderw.une.edu.au/gflow.xlsx) · [xGxAx2.xls](https://jvanderw.une.edu.au/xGxAx2.xls)
