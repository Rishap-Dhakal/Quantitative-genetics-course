# Module 11 - GxE: genetic correlation, Finlay-Wilkinson, AMMI, factor-analytic structure
set.seed(5); ng <- 20; ne <- 8; nr <- 3
env <- seq(-2, 2, length.out = ne); g <- rnorm(ng, 0, .8); slope <- 1 + rnorm(ng, 0, .35)
d <- expand.grid(rep = 1:nr, E = 1:ne, G = 1:ng)
d$y <- 6 + g[d$G] + slope[d$G]*env[d$E] + rnorm(nrow(d), 0, .5)
Y <- tapply(d$y, list(d$G, d$E), mean)
ei <- colMeans(Y) - mean(Y)                                 # environmental index
fw <- t(apply(Y, 1, function(z) coef(lm(z ~ ei)))); cat("cor(true, FW slope) =", round(cor(slope, fw[,2]),2), "\n")
I <- sweep(sweep(Y,1,rowMeans(Y)),2,colMeans(Y)) + mean(Y)  # interaction residuals
sv <- svd(I); cat("AMMI: % of GxE in first 3 axes:", round(100*sv$d[1:3]^2/sum(sv$d^2),1), "\n")
rG <- cor(Y); cat(sprintf("r between adjacent envs %.2f, between extreme envs %.2f\n", rG[4,5], rG[1,ne]))
# Correlated response: select in env 1, perform in env 2
cr <- function(rg, h1, h2) rg*h1/h2; cat("Indirect/direct efficiency, rg=.6, equal h:", cr(.6,.5,.5), "\n")
# FA(1) genetic covariance: G = LL' + Psi
L <- c(.9,.8,.5,.2); Psi <- diag(c(.1,.1,.3,.5)); print(round(cov2cor(tcrossprod(L)+Psi),2))
# Random regression = same idea with a continuous covariate: Var(u(t)) = phi(t) K phi(t)'
K <- matrix(c(1,.2,.2,.3),2); x <- c(-1,0,1); Phi <- cbind(sqrt(.5), sqrt(1.5)*x)
print(round(Phi%*%K%*%t(Phi),3))
