# Population standard deviation (denominator n).
stdev <- function(data) {
  if (!is.numeric(data) || !length(data) || any(!is.finite(data))) stop("Invalid data")
  mu <- sum(data)/length(data)
  sqrt(sum((data-mu)^2)/length(data))
}
