# Module 10 - GBLUP = SNP-BLUP, prediction accuracy, and the H-inverse of ssGBLUP
set.seed(11); n <- 500; m <- 1500; h2 <- .5; nq <- 100
# Founder haplotypes + mosaic descendants, so that LD and relationships exist
fh <- matrix(rbinom(40*m, 1, rep(runif(m,.1,.9), each = 40)), 40)
gam <- function() { b <- sort(sample(m, 14)); seg <- findInterval(1:m, b) + 1; f <- sample(40, 15, TRUE); fh[cbind(f[seg], 1:m)] }
M <- t(replicate(n, gam() + gam())); M <- M[, apply(M,2,var) > 0]; m <- ncol(M)
q <- sample(m, nq); g <- M[,q] %*% rnorm(nq); g <- g/sd(g)*sqrt(h2); y <- g + rnorm(n, 0, sqrt(1-h2))
p <- colMeans(M)/2; W <- sweep(M, 2, 2*p); c0 <- 2*sum(p*(1-p)); G <- tcrossprod(W)/c0     # VanRaden 1
tr <- 1:400; te <- 401:500; lam <- (1-h2)/h2; yc <- y[tr] - mean(y[tr])
u_g <- G[,tr] %*% solve(G[tr,tr] + diag(lam,400), yc)                       # GBLUP
a   <- t(W[tr,]) %*% solve(tcrossprod(W[tr,]) + diag(lam*c0,400), yc)       # SNP-BLUP effects
u_s <- W %*% a
stopifnot(all.equal(as.vector(u_g), as.vector(u_s))); cat("GBLUP and SNP-BLUP give identical GEBV\n")
cat(sprintf("Accuracy in 100 unphenotyped animals: %.2f\n", cor(u_g[te], g[te])))
cat(sprintf("Predictive ability r(GEBV,y) = %.2f; divided by h = %.2f; dispersion slope = %.2f\n",
            cor(u_g[te],y[te]), cor(u_g[te],y[te])/sqrt(h2), coef(lm(y[te]~u_g[te]))[2]))
# Deterministic expectation (Daetwyler) with Me = 2 Ne L Nchr / ln(4 Ne L)
daet <- function(N, h2, Ne, L = 1, Nchr = 30) { Me <- 2*Ne*L*Nchr/log(4*Ne*L); c(Me = Me, acc = sqrt(N*h2/(N*h2 + Me))) }
print(round(sapply(c(Ne100=100, Ne500=500, Ne1000=1000), function(Ne) daet(5000,.5,Ne)), 2))
# H-inverse on a toy pedigree: 1,2 founders; 3,4 progeny; 3 and 4 genotyped and more alike than expected
A <- matrix(c(1,0,.5,.5, 0,1,.5,.5, .5,.5,1,.5, .5,.5,.5,1), 4); Gs <- matrix(c(1,.62,.62,1),2)
Hi <- solve(A); Hi[3:4,3:4] <- Hi[3:4,3:4] + solve(Gs) - solve(A[3:4,3:4])
cat("H (genomic information spreads to the ungenotyped parents):\n"); print(round(solve(Hi),3))
