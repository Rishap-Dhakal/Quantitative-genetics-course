# 3. Response to selection

*Goal: predict genetic gain and know which lever to pull.*

## The breeder's equation

```math
R = i\, r\, \sigma_A \qquad\qquad \Delta G_{\text{year}} = \frac{i_m r_m + i_f r_f}{L_m + L_f}\,\sigma_A
```

Four levers: selection **intensity** $i$, **accuracy** $r$, genetic **standard deviation** $\sigma_A$, and **generation interval** $L$. For mass selection on one own record $r = h$, which gives the familiar $R = h^2 S$, where $S = i\sigma_P$.

## Intensity

Select the best proportion $p$ of a normal distribution, truncating at $t$. Then $i = \varphi(t)/p$, where $\varphi$ is the normal density.

| Selected | $t$ | $i$ |
|---|---|---|
| 50% | 0.00 | 0.80 |
| 20% | 0.84 | 1.40 |
| 10% | 1.28 | 1.75 |
| 5% | 1.65 | 2.06 |
| 1% | 2.33 | 2.67 |

<!--viz:select-->
![Truncation selection and the response in the progeny](../img/select.png)

**Look for this:** going from 10% to 1% selected needs ten times as many candidates and lifts $i$ by only about 50%. Intensity has steep diminishing returns. In small groups $i$ is lower than the table says, and lower again when candidates are related.

## Accuracy

| Information | Accuracy |
|---|---|
| One own record | $\sqrt{h^2}$ |
| $n$ repeated records, repeatability $t$ | $\sqrt{\dfrac{n h^2}{1+(n-1)t}}$ |
| $n$ half-sib progeny | $\sqrt{\dfrac{n}{n+\lambda}},\quad \lambda=\dfrac{4-h^2}{h^2}$ |

<!--viz:accuracy-->
![Accuracy against number of progeny for several heritabilities](../img/accuracy.png)

**Look for this:** at $h^2=0.25$ an own record gives 0.50; ten progeny give 0.63; fifty give 0.88. Low-heritability traits gain most from relatives and progeny.

## Worked example: is progeny testing worth it?

$\sigma_A = 2$. Select 5% of males and 50% of females.

- **Young sires**, accuracy 0.5, $L_m=2,\ L_f=4$: $(2.06\times0.5 + 0.80\times0.5)\times 2/6 = 0.48$ per year.
- **Progeny-tested sires**, accuracy 0.88, $L_m=5,\ L_f=4$: $(2.06\times0.88 + 0.80\times0.5)\times 2/9 = 0.49$ per year.

Accuracy rose by 76% and the yearly gain barely moved, because the extra accuracy was paid for in time. This is the calculation that made genomic selection attractive (module 10).

## Truncation across age classes

Older animals are more accurately evaluated; younger ones carry newer genetics. Do not fix the number from each age group. Rank everyone on EBV and use **one truncation point across all classes**. The best age structure then falls out by itself.

## Common mistakes

- Comparing schemes per generation when the difference is in $L$.
- Using male intensity for both sexes.
- Forgetting that $S$ is phenotypic superiority and only $h^2$ of it is passed on.

## Lab

[`R/03_selection_response.R`](../R/03_selection_response.R): theory predicts 2.22 units of response, simulation returns 2.21.

## Original material

- 2016: [EBV accuracy](https://jvanderw.une.edu.au/Day1aEBVacc.pdf) · [Change of mean](https://jvanderw.une.edu.au/Day1bSelectionResp.pdf) · [Exercises](https://jvanderw.une.edu.au/Day1Exercises.doc) · [Answers](https://jvanderw.une.edu.au/Day1Exercises_answers.pdf)
- 2024: [Response to selection](https://jvanderw.une.edu.au/04_Response_to_selection.pdf) · 2009: [Walsh, selection theory](http://nitro.biosci.arizona.edu/workshops/Armidale2009/Armidale-09.html)
- Spreadsheets: [selint.xls](https://jvanderw.une.edu.au/selint.xls) · [truncsel.xls](https://jvanderw.une.edu.au/truncsel.xls) · [STEBVaccuracy.xlsm](https://jvanderw.une.edu.au/STEBVaccuracy.xlsm)
