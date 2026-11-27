# Simple moving average: one result per complete window.
sma <- function(data, period) {
  if (!is.numeric(data) || !length(data)) stop("Use a nonempty finite numeric vector")
  if (length(period)!=1 || !is.finite(period) || period<1 || period!=floor(period)) stop("Invalid period")
  if (length(data)<period) stop("Data length should be greater than or equal to the period")
  vapply(seq_len(length(data)-period+1), function(i) sum(data[i:(i+period-1)])/period, numeric(1))
}
