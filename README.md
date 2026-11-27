# BDA400 Assignment 5 – Technical Analysis using R, Development Phase

Nine separate base-R indicator implementations, historical stock CSVs carried forward from Assignment 2, a portfolio analysis script and automated checks.

## Run
Extract the folder. In R or RStudio set the working directory to Assignment5. Run `source("test_indicators.R")`, then `source("run_analysis.R")`. No additional R packages are required. Outputs are generated locally; no network is needed. Tests have been authored but not executed in the preparation environment.

## Conventions
SMA returns complete windows only; EMA starts at the first price. Standard deviation uses population n. Regression uses the exact window bounds in the brief. RSI seeds once before Wilder smoothing (avoids double-counting the initial change); flat RSI is 50. StochRSI uses the brief's global normalization (not suitable for historical backtesting because it uses future values), with 0.5 for constant RSI. Cross functions return strings per pseudocode rather than Boolean vectors as described in the prose. Trading signals use only moving-average crosses, not global StochRSI. Missing warm-up values are not signals.

Data provenance is recorded in data/data_source.txt, copied from Assignment 2; no fresh download is claimed. The cover page needs the actual repository URL before submission.
