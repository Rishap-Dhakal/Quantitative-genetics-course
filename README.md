# Quantitative genetics course

A self-study course in quantitative genetics and animal breeding. It has 13 modules, each with an interactive figure, a worked example, an R lab, a quiz and flashcards. It follows the topics taught in the Armidale Animal Breeding Summer Courses, 2003 to 2026.

**Start here:** open `docs/index.html` in a browser. Progress is saved in that browser.

| # | Module | Lab |
|---|---|---|
| 1 | [From genes to genetic variance](course/01-genes-to-variance.md) | [R](R/01_single_locus.R) |
| 2 | [Linear models](course/02-linear-models.md) | [R](R/02_linear_models.R) |
| 3 | [Response to selection](course/03-response-to-selection.md) | [R](R/03_selection_response.R) |
| 4 | [Selection, variance and inbreeding](course/04-variance-and-inbreeding.md) | [R](R/04_variance_inbreeding.R) |
| 5 | [Breeding values and BLUP](course/05-blup.md) | [R](R/05_blup_animal_model.R) |
| 6 | [Estimating variance components](course/06-variance-components.md) | [R](R/06_variance_components.R) |
| 7 | [Multi-trait selection and breeding objectives](course/07-multi-trait-selection.md) | [R](R/07_selection_index.R) |
| 8 | [Bayesian methods](course/08-bayesian-methods.md) | [R](R/08_bayes_gibbs.R) |
| 9 | [LD, QTL mapping and GWAS](course/09-ld-qtl-gwas.md) | [R](R/09_ld_gwas.R) |
| 10 | [Genomic prediction](course/10-genomic-prediction.md) | [R](R/10_genomic_prediction.R) |
| 11 | [Genotype by environment interaction](course/11-gxe.md) | [R](R/11_gxe.R) |
| 12 | [Designing breeding programs](course/12-breeding-program-design.md) | [R](R/12_breeding_program.R) |
| 13 | [Wider topics](course/13-wider-topics.md) | [R](R/13_wider_topics.R) |

Also: [quiz and flashcards as text](quiz/README.md) and the [source map by year](SOURCES.md).

## Put it on GitHub

Create an empty repository on GitHub, then run this in the folder, with your own user and repository name:

```bash
git init -b main
git add .
git commit -m "Quantitative genetics course"
git remote add origin https://github.com/YOUR-USER/YOUR-REPO.git
git push -u origin main
```

For a live website, open **Settings → Pages**, choose **Deploy from a branch**, then `main` and `/docs`.

## Run the labs

The scripts use base R only: `Rscript R/05_blup_animal_model.R`.

## Change the course

Edit `course/*.md` or `quiz/quiz.txt`, then rebuild the site with `npm install && npm run build`.

## Credit

The topics and linked lectures come from [Professor Julius van der Werf's page](https://jvanderw.une.edu.au/) and the teachers named in [SOURCES.md](SOURCES.md). Their files are linked, not included, because the site states no licence for reuse. The text, code and figures here were written by Rishap Dhakal using Claude and are not endorsed by those teachers. `SOURCES.md` says what was and was not read.


