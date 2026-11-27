# Character return values follow the supplied pseudocode.
crossover <- function(arr1, arr2) {
  if (!is.numeric(arr1) || !is.numeric(arr2) || length(arr1)!=length(arr2)) stop("Both arrays should have the same length and be numeric")
  n <- length(arr1); out <- rep("None",n)
  if (n>0) out[1] <- "None"
  if (n>1) for (i in 2:n) {
    if (any(!is.finite(c(arr1[c(i-1,i)],arr2[c(i-1,i)])))) next
    up <- arr1[i]>arr2[i] && arr1[i-1]<=arr2[i-1]
    down <- arr1[i]<arr2[i] && arr1[i-1]>=arr2[i-1]
    if (up) out[i] <- "Up" else if (down) out[i] <- "Down"
  }
  out
}
