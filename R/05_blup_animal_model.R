# Module 5 - BLUP animal model from scratch
# Pedigree (0 = unknown). Animals 1-3 are base; 4-8 have parents; records on 4-8.
sire <- c(0,0,0,1,3,1,4,3); dam <- c(0,0,0,0,2,2,5,6)
y    <- c(4.5, 2.9, 3.9, 3.5, 5.0); sex <- factor(c("M","F","F","M","M"))
n <- 8; lambda <- 2                                   # VE/VA, i.e. h2 = 1/3
makeA <- function(s, d) { n <- length(s); A <- matrix(0,n,n)
  for (i in 1:n) { if (i>1) for (j in 1:(i-1)) A[i,j] <- A[j,i] <-
        .5*((if (s[i]) A[j,s[i]] else 0) + (if (d[i]) A[j,d[i]] else 0))
    A[i,i] <- 1 + if (s[i] && d[i]) .5*A[s[i],d[i]] else 0 }; A }
# Henderson's direct rules for A-inverse (with inbreeding)
makeAinv <- function(s, d) { n <- length(s); F <- diag(makeA(s,d)) - 1; Ai <- matrix(0,n,n)
  for (i in 1:n) { p <- c(s[i], d[i]); p <- p[p > 0]
    dii <- switch(length(p)+1, 1, .75 - .25*F[p[1]], .5 - .25*(F[p[1]] + F[p[2]]))
    w <- c(1, rep(-.5, length(p))); id <- c(i, p)
    Ai[id,id] <- Ai[id,id] + outer(w,w)/dii }; Ai }
Ai <- makeAinv(sire, dam); stopifnot(all.equal(Ai, solve(makeA(sire, dam))))
X <- model.matrix(~ sex - 1); Z <- cbind(matrix(0,5,3), diag(5))
C <- rbind(cbind(crossprod(X), t(X)%*%Z), cbind(t(Z)%*%X, crossprod(Z) + Ai*lambda))
sol <- solve(C, c(t(X)%*%y, t(Z)%*%y))
Cuu <- solve(C)[-(1:2), -(1:2)]
F   <- diag(makeA(sire,dam)) - 1
acc <- sqrt(1 - diag(Cuu)*lambda/(1 + F))             # r = sqrt(1 - PEV/((1+F)VA)); PEV = Cuu*VE
cat("fixed effects (F, M):", round(sol[1:2],3), "\n")
print(data.frame(animal = 1:8, EBV = round(sol[-(1:2)],3), accuracy = round(acc,3)))
# Same answer from the selection-index form  u = A Z' V^-1 (y - Xb)
A <- makeA(sire, dam); V <- Z%*%A%*%t(Z) + diag(5)*lambda; Vi <- solve(V)
b <- solve(t(X)%*%Vi%*%X, t(X)%*%Vi%*%y); u <- A%*%t(Z)%*%Vi%*%(y - X%*%b)
stopifnot(all.equal(as.vector(u), as.vector(sol[-(1:2)]))); cat("MME and GLS/index forms agree\n")
