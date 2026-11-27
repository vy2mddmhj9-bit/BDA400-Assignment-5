# Requires rsi.R and sma.R. Global normalization follows the brief.
stoch_rsi <- function(data, period, k_period, d_period) {
  for (v in list(k_period,d_period)) if (length(v)!=1 || !is.finite(v) || v<1 || v!=floor(v)) stop("Invalid smoothing period")
  r <- rsi(data,period); valid <- is.finite(r)
  k <- rep(NA_real_,length(r))
  if (any(valid)) {
    lo <- min(r[valid]); hi <- max(r[valid])
    k[valid] <- if (hi==lo) 0.5 else (r[valid]-lo)/(hi-lo)
  }
  smooth <- function(x,n) if (length(x)<n) numeric(0) else sma(x,n)
  kl <- smooth(k,k_period); dl <- smooth(kl,d_period)
  list(k_line=kl,d_line=dl)
}
