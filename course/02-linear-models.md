# 2. Linear models

*Goal: write any design as $y = Xb + e$, solve it, and know which questions the data can answer.*

## The core idea

```math
y = Xb + e, \qquad E(e)=0,\quad \mathrm{Var}(e)=V
```

| Method | Assumption | Estimator |
|---|---|---|
| Ordinary least squares | $V = I\sigma^2$ | $X'X\hat b = X'y$ |
| Generalised least squares | any known $V$ | $X'V^{-1}X\hat b = X'V^{-1}y$ |
| Maximum likelihood | normality added | same $\hat b$ as GLS when $V$ is known |

GLS is **BLUE**: best (minimum variance), linear, unbiased. Everything in later modules is GLS with a structured $V$.

## Rank and estimability

A model with an overall mean and every treatment level has more parameters than information, so $X'X$ has no unique inverse. There are infinitely many solutions, and software picks one by imposing a constraint.

A function $k'b$ is **estimable** if every solution gives the same answer. Formally $k'(X'X)^-X'X = k'$. Treatment *differences* are estimable; a treatment effect by itself is not.

## Worked example

Yields for A: 12, 14, 11; B: 17, 19, 16; C: 18, 15.

| Parameter | Solution with $\mu=0$ | Solution with $A=0$ |
|---|---|---|
| $\mu$ | 0 | 12.33 |
| A | 12.33 | 0 |
| B | 17.33 | 5.00 |
| C | 16.50 | 4.17 |
| **B − A** | **5.00** | **5.00** |

The solutions disagree on every parameter and agree on the contrast. For the test of any treatment difference, $F_{2,5} = 7.53$, $p = 0.031$.

## Fixed or random?

Ask what you want from the effect. Treat it as **random** when the levels are a sample from a distribution and you want to predict them, or borrow strength across them. Random effects are shrunk towards zero:

```math
\text{fixed: } \bar y_i - \bar y \qquad\qquad \text{random: } \frac{n_i}{n_i + \sigma^2_e/\sigma^2_u}\,(\bar y_i - \bar y)
```

<!--viz:shrink-->
![Fixed and random estimates compared for sires with few or many progeny](../img/shrink.png)

**Look for this:** the sire with 2 progeny has an extreme average, and shrinkage pulls it back the most. Raise the variance ratio and everyone moves towards zero.

## Hypothesis tests

- **Fixed effects:** F or Wald test. In mixed models, adjust the denominator degrees of freedom (Kenward–Roger or Satterthwaite).
- **Nested models:** likelihood ratio, $2(\ell_1-\ell_0) \sim \chi^2$. Never use REML likelihoods to compare models with *different fixed effects*.

## When the data are not normal

For counts, binary scores or categories use a **generalised linear mixed model**: a distribution, a link $g(\mu)=\eta$, and a linear predictor $\eta = Xb + Zu$. For binary data with a logit link the residual variance on the underlying scale is fixed at $\pi^2/3$; with a probit link it is 1.

## Common mistakes

- Interpreting a raw solution instead of a contrast.
- Dropping a non-significant contemporary group. It belongs in the model because of the design.
- Back-transforming a link-scale mean and calling it the population mean.

## Lab

[`R/02_linear_models.R`](../R/02_linear_models.R): solve the example under two constraints and test estimability.

## Original material

- Linear models notes: [Introduction](https://jvanderw.une.edu.au/Chapter1.pdf) · [Matrix algebra](https://jvanderw.une.edu.au/Chapter2.pdf) · [Linear models](https://jvanderw.une.edu.au/Chapter3.pdf) · [Estimation](https://jvanderw.une.edu.au/Chapter4.pdf) · [Hypothesis tests](https://jvanderw.une.edu.au/Chapter5.pdf) · [Mixed models](https://jvanderw.une.edu.au/Chapter7.pdf) · [Tests in mixed models](https://jvanderw.une.edu.au/Chapter8.pdf)
- 2007, Kachman: [Generalized linear mixed models](http://statistics.unl.edu/Faculty/Steve/glmm/2007/)
