# Seed with first observation, as specified in the brief.
ema <- function(data, period) {
  if (!is.numeric(data) || !length(data) || any(!is.finite(data))) stop("Use a nonempty finite numeric vector")
  if (length(period)!=1 || !is.finite(period) || period<1 || period!=floor(period)) stop("Invalid period")
  a <- 2/(period+1)
  out <- numeric(length(data)); out[1] <- data[1]
  if (length(data)>1) for (i in 2:length(data)) out[i] <- out[i-1]+a*(data[i]-out[i-1])
  out
}
