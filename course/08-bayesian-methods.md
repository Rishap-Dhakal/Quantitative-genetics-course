# 8. Bayesian methods

*Goal: read a posterior, understand Gibbs sampling, and see why BLUP is already Bayesian.*

## The core idea

```math
p(\theta\mid y) \propto p(y\mid\theta)\,p(\theta) \qquad \text{posterior} \propto \text{likelihood}\times\text{prior}
```

A 95% credible interval contains the parameter with probability 0.95, **given the model and the prior**. A 95% confidence interval is a statement about repeated experiments, not about this one.

<!--viz:beta-->
![Prior, likelihood and posterior for a disease prevalence](../img/beta.png)

**Look for this:** with little data the posterior sits near the prior. Multiply the data by five and the prior hardly matters.

## Worked example

Prior Beta(2, 8) for the prevalence of a condition: mean 0.20, worth about ten earlier animals. Data: 12 affected of 30. The posterior is Beta(2+12, 8+18) = Beta(14, 26).

- Posterior mean $14/40 = 0.35$, between the prior 0.20 and the data 0.40.
- 95% credible interval 0.21 to 0.50.

## BLUP as a Bayesian estimate

In BLUP, $u\sim N(0, A\sigma^2_A)$ is a prior on breeding values. With known variances and a flat prior on $b$, the posterior mean of $u$ **is** BLUP and the posterior variance is the PEV. Shrinkage is what a prior does.

## MCMC

When the posterior has no closed form, draw samples from it.

| Sampler | How it works | Needs |
|---|---|---|
| Gibbs | draw each parameter from its conditional distribution given the rest | known conditionals |
| Metropolis–Hastings | propose a move, accept with probability $\min(1, \text{ratio})$ | tuning of the proposal |

Gibbs for the sire model cycles through: mean (normal), sire effects (normal, centred on the BLUP solution), $\sigma^2_s$ and $\sigma^2_e$ (scaled inverse chi-square).

In the lab the chain gives a posterior mean $h^2$ of 0.32 with interval 0.15–0.56 (truth 0.40), and $P(h^2>0.2\mid y)=0.90$. The 5000 kept samples are worth only about 840 independent ones, because successive draws are correlated.

**Check every chain:** discard burn-in, run several chains from different starts, inspect traces, report effective sample size, and repeat with a different prior.

## The Bayesian alphabet

All members fit $y = 1\mu + \sum_j z_j a_j + e$. They differ in the prior on SNP effects $a_j$.

| Method | Prior on SNP effects | Suits |
|---|---|---|
| Ridge / SNP-BLUP | normal, one variance | many tiny effects |
| BayesA | $t$-distributed | some larger effects |
| BayesB | mostly exactly zero, rest $t$ | few larger effects |
| BayesCπ | zero with probability π, rest normal; π estimated | sparse, simpler |
| Bayesian LASSO | double exponential | many near zero |
| BayesR | mixture of normals including zero | mixed architecture |

With more markers than records the priors *never* wash out for individual SNP effects. Predictions can still agree closely between methods while the estimated effects differ.

## Common mistakes

- Calling a flat prior "uninformative" on every scale. Flat on a variance is not flat on heritability.
- Reporting only the mean of a skewed variance posterior.
- Claiming genetic architecture from the prior that predicted best.

## Lab

[`R/08_bayes_gibbs.R`](../R/08_bayes_gibbs.R): write a Gibbs sampler for heritability in about ten lines.

## Original material

- 2026, Blasco: [Part 1](https://jvanderw.une.edu.au/Bayesian%20Inference%20Part%201.pdf) · [Part 2](https://jvanderw.une.edu.au/Bayesian%20Inference%20Part%202.pdf) · [Problems](https://jvanderw.une.edu.au/Bayesian%20Inference%20Problems.pdf)
- 2010, Garrick and Fernando: [Part 1](https://jvanderw.une.edu.au/Part1.pdf) · [Part 2](https://jvanderw.une.edu.au/Part2.pdf) · [Part 3](https://jvanderw.une.edu.au/Part3.pdf) · Goddard: [Gibbs sampling](https://jvanderw.une.edu.au/Chapter21.pdf) · 2004: [Practical Bayes](https://jvanderw.une.edu.au/aabc_materials2004.htm)
- 2012, Gianola and de los Campos: [Labs](https://jvanderw.une.edu.au/GdlCHandouts.pdf)
