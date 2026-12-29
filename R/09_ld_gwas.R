# Module 9 - LD and GWAS, with and without correction for population structure
hap <- c(AB=.5, Ab=.1, aB=.1, ab=.3); pA <- .6; pB <- .6; D <- hap[["AB"]] - pA*pB
cat(sprintf("D = %.3f  r2 = %.3f  D' = %.3f\n", D, D^2/(pA*(1-pA)*pB*(1-pB)), D/min(pA*(1-pB),(1-pA)*pB)))
set.seed(3); n <- 600; m <- 1000; pop <- rep(0:1, each = n/2)
p0 <- runif(m,.1,.9); f <- 5                               # two sub-populations drifted apart
P1 <- rbeta(m, p0*f*2, (1-p0)*f*2); P2 <- rbeta(m, p0*f*2, (1-p0)*f*2)
M <- sapply(1:m, function(j) rbinom(n, 2, ifelse(pop==0, P1[j], P2[j])))
ok <- colMeans(M)/2 > .05 & colMeans(M)/2 < .95; M <- M[,ok]; m <- ncol(M)
qtl <- 100; y <- .5*scale(M[,qtl])[,1] + 1.0*pop + rnorm(n)      # the pop difference is environmental
PC <- svd(scale(M), nu = 2, nv = 0)$u
gwas <- function(cov) { Q <- qr(cbind(rep(1, n), cov)); ry <- qr.resid(Q, y); rM <- qr.resid(Q, M)
  r <- colSums(rM*ry)/sqrt(colSums(rM^2)*sum(ry^2)); df <- n - Q$rank - 1; 2*pt(-abs(r*sqrt(df/(1-r^2))), df) }
p1 <- gwas(NULL); p2 <- gwas(PC); bon <- .05/m
lam <- function(p) median(qchisq(p,1,lower.tail=FALSE))/qchisq(.5,1)
for (z in list(list("no correction",p1), list("with 2 PCs   ",p2)))
  cat(sprintf("%s lambda %.2f  false hits %d  QTL found %s\n", z[[1]], lam(z[[2]]), sum(z[[2]][-qtl] < bon), z[[2]][qtl] < bon))
stopifnot(lam(p1) > 2, lam(p2) < 1.3)
