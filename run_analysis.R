source("load_indicators.R")
# Change these settings to filter the historical portfolio.
start_date <- as.Date("2026-09-01"); end_date <- as.Date("2026-10-31")
time_frame <- "Daily" # Daily, Weekly or Monthly
price_source <- "Close" # Open, High, Low, Close or Adjusted
rsi_limit <- 70
stopifnot(time_frame %in% c("Daily","Weekly","Monthly"), price_source %in% c("Open","High","Low","Close","Adjusted"))
dir.create("outputs",showWarnings=FALSE)
portfolio <- list()
for (symbol in c("AAPL","MSFT","GOOG")) {
  d <- read.csv(file.path("data",paste0(symbol,"_data.csv")))
  d$Date <- as.Date(d$Date); d <- d[order(d$Date),]
  d <- d[d$Date>=start_date & d$Date<=end_date,]
  if (!nrow(d)) next
  if (time_frame!="Daily") {
    group <- if (time_frame=="Weekly") format(d$Date,"%G-%V") else format(d$Date,"%Y-%m")
    d <- do.call(rbind,lapply(split(d,group),function(z) data.frame(Date=tail(z$Date,1),Open=z$Open[1],High=max(z$High),Low=min(z$Low),Close=tail(z$Close,1),Volume=sum(z$Volume),Adjusted=tail(z$Adjusted,1))))
  }
  x <- d[[price_source]]; n <- length(x)
  aligned <- function(v) if (length(v)>n) stop("Invalid alignment") else c(rep(NA_real_,n-length(v)),v)
  ma <- function(k) if(n<k) rep(NA_real_,n) else aligned(sma(x,k))
  d$SMA5 <- ma(5); d$SMA10 <- ma(10); d$EMA <- ema(x,5)
  m <- macd(x,12,26,9); d$MACD <- m$macd_line; d$MACD_signal <- m$signal_line; d$MACD_histogram <- m$histogram
  d$RSI <- rsi(x,14); s <- stoch_rsi(x,14,3,3); d$StochK <- aligned(s$k_line); d$StochD <- aligned(s$d_line)
  d$Stdev <- stdev(x); d$Regression <- if(n>=2) aligned(linreg(x,n,0)$predicted_values) else NA_real_
  cross <- crossover(d$SMA5,d$SMA10); under <- crossunder(d$SMA5,d$SMA10)
  d$Signal <- ifelse(cross=="Up","Buy",ifelse(under=="True","Sell","Hold"))
  portfolio[[symbol]] <- d
  write.csv(d,file.path("outputs",paste0(symbol,"_indicators.csv")),row.names=FALSE)
  write.csv(d[!is.na(d$RSI) & d$RSI<rsi_limit,],file.path("outputs",paste0(symbol,"_filtered.csv")),row.names=FALSE)
  print(tail(d,3))
}
cat("Analysis complete. See outputs directory.\n")
