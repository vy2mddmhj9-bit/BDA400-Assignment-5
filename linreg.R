# Follow the exact window bounds in the supplied pseudocode.
linreg <- function(regressionSource, regressionLength, regressionOffset) {
  n <- length(regressionSource)
  if (!is.numeric(regressionSource) || any(!is.finite(regressionSource))) stop("Invalid source")
  if (length(regressionLength)!=1 || length(regressionOffset)!=1 || any(!is.finite(c(regressionLength,regressionOffset))) || any(c(regressionLength,regressionOffset)!=floor(c(regressionLength,regressionOffset))) || regressionLength<2 || regressionLength>n || regressionOffset<0 || regressionOffset>=regressionLength) stop("Invalid regression window")
  a <- max(1,n-regressionLength+regressionOffset); b <- min(n,n-regressionOffset)
  if (b-a<1) stop("Regression requires at least two points")
  y <- regressionSource[a:b]; x <- seq_along(y)
  slope <- sum((x-mean(x))*(y-mean(y)))/sum((x-mean(x))^2)
  intercept <- mean(y)-slope*mean(x)
  list(slope=slope, intercept=intercept, predicted_values=intercept+slope*x)
}
