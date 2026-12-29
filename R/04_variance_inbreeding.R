# Module 4 - Bulmer effect and inbreeding
bulmer <- function(p, h2, gens = 6, VA0 = 1) {
  t <- qnorm(1 - p); i <- dnorm(t)/p; k <- i*(i - t)
  VE <- VA0*(1/h2 - 1); VA <- VA0; out <- NULL
  for (g in 0:gens) {
    h <- VA/(VA + VE)
    out <- rbind(out, c(gen = g, VA = VA, h2 = h, R = i*sqrt(h)*sqrt(VA)))
    VA <- 0.5*(1 - k*h)*VA + 0.5*VA0             # between-family part shrinks, Mendelian part does not
  }
  out
}
print(round(bulmer(.1, .5), 3))
Ne <- function(Nm, Nf) 4*Nm*Nf/(Nm + Nf)
for (x in list(c(1,100), c(5,100), c(20,100), c(50,50)))
  cat(sprintf("Nm %3d Nf %3d  Ne %6.1f  dF %.3f%%\n", x[1], x[2], Ne(x[1],x[2]), 50/Ne(x[1],x[2])))
# Inbreeding from a pedigree: tabular A matrix
makeA <- function(s, d) {
  n <- length(s); A <- matrix(0, n, n)
  for (i in 1:n) {
    if (i > 1) for (j in 1:(i-1)) {
      A[i,j] <- A[j,i] <- 0.5*((if (s[i]) A[j,s[i]] else 0) + (if (d[i]) A[j,d[i]] else 0))
    }
    A[i,i] <- 1 + if (s[i] && d[i]) 0.5*A[s[i], d[i]] else 0
  }
  A
}
# 1,2 founders; 3,4 full sibs; 5 = 3 x 4
A <- makeA(c(0,0,1,1,3), c(0,0,2,2,4)); print(A)
cat("F of a full-sib mating:", A[5,5] - 1, "\n"); stopifnot(A[5,5] == 1.25)
