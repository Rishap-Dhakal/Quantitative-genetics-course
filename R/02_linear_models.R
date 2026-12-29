# Module 2 - Least squares by hand: normal equations, estimability, F test
y   <- c(12, 14, 11, 17, 19, 16, 18, 15)
trt <- factor(c("A","A","A","B","B","B","C","C"))
X <- cbind(1, model.matrix(~ trt - 1)); colnames(X) <- c("mu","A","B","C")
cat("columns:", ncol(X), " rank:", qr(X)$rank, "\n")      # rank-deficient
XtX <- crossprod(X); Xty <- crossprod(X, y)
# Constraint mu = 0 gives one generalised-inverse solution
Gi <- matrix(0, 4, 4); Gi[2:4, 2:4] <- solve(XtX[2:4, 2:4])
b1 <- Gi %*% Xty
# Constraint A = 0 gives another
Gi2 <- matrix(0, 4, 4); Gi2[-2,-2] <- solve(XtX[-2,-2])
b2 <- Gi2 %*% Xty
print(cbind(sol_mu0 = b1[,1], sol_A0 = b2[,1]))
k <- c(0, -1, 1, 0)                                       # contrast B - A
cat("B - A from both solutions:", sum(k*b1), sum(k*b2), "\n")
stopifnot(all.equal(sum(k*b1), sum(k*b2)))                # estimable => identical
# k'b is estimable if k'(X'X)^-(X'X) = k'
est <- function(k) isTRUE(all.equal(as.vector(k %*% Gi %*% XtX), k))
cat("B-A estimable?", est(k), "  A alone estimable?", est(c(0,1,0,0)), "\n")
e   <- y - X %*% b1; dfe <- length(y) - qr(X)$rank; s2 <- sum(e^2)/dfe
SSR <- sum(b1 * Xty) - length(y)*mean(y)^2
cat(sprintf("s2 = %.3f  F = %.3f  p = %.4f\n", s2, SSR/2/s2, pf(SSR/2/s2, 2, dfe, lower.tail = FALSE)))
stopifnot(all.equal(SSR/2/s2, anova(lm(y ~ trt))[1, 4]))
