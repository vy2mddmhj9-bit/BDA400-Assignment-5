# Wilder RSI; seed once with the first period of price changes.
rsi <- function(data, period) {
  if (!is.numeric(data) || !length(data) || any(!is.finite(data))) stop("Use a nonempty finite numeric vector")
  if (length(period)!=1 || !is.finite(period) || period<1 || period!=floor(period)) stop("Invalid period")
  n <- length(data); out <- rep(NA_real_,n)
  if (n<=period) return(out)
  gains <- pmax(diff(data),0); losses <- pmax(-diff(data),0)
  g <- mean(gains[seq_len(period)]); l <- mean(losses[seq_len(period)])
  score <- function(g,l) if (l==0) {if (g==0) 50 else 100} else 100-100/(1+g/l)
  out[period+1] <- score(g,l)
  if (n>period+1) for (i in (period+2):n) {
    g <- (g*(period-1)+gains[i-1])/period
    l <- (l*(period-1)+losses[i-1])/period
    out[i] <- score(g,l)
  }
  out
}
