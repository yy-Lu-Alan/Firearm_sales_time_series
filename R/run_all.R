# =============================================================================
# run_all.R
# Reproduce the full analysis. Run from the repository root:
#   source("R/run_all.R")      # in R / RStudio
#   Rscript R/run_all.R        # in a terminal
# Uses base R only (stats + graphics); no extra packages needed.
# =============================================================================

source("R/data.R")           # read data, build Y_t, train/test split
source("R/eda.R")            # time series plot, monthly seasonality
source("R/decomposition.R")  # trend + month effects, residual ACF/PACF
source("R/arma_models.R")    # AR(2) / MA(2) / ARMA(1,1), Ljung-Box
source("R/forecast.R")       # 2015 forecasts vs. same-month benchmark
source("R/maryland.R")       # Maryland 2013 event window

cat("\nDone. Figures saved in Figures/.\n")
