# =============================================================================
# decomposition.R
# Remove the linear trend and month effects with regression, then examine
# the remaining serial dependence in the residuals (ACF / PACF).
# Requires: data.R
# =============================================================================

# ---- Trend + month-effect regression (January = reference month) -----------
# Y_t = b0 + b1 * t + sum_{m=2}^{12} g_m * I{month(t) = m} + R_t
trend_fit = lm(y ~ t + month, data = train)
print(coef(trend_fit))
r = residuals(trend_fit)

png("Figures/fig3_trend_seasonal_residuals.png", width = 1800, height = 900, res = 200)
plot(train$t, r, type = "l",
     xlab = "Training month index (Jan 2000 = 1)",
     ylab = "Observed minus fitted sales (firearms)",
     main = "Residuals After Removing Trend and Month Effects")
abline(h = 0, lty = 2)
dev.off()

# ---- Sample ACF and PACF of the regression residuals -----------------------
png("Figures/fig4_residual_acf_pacf.png", width = 1800, height = 700, res = 200)
par(mfrow = c(1, 2))
acf(r, lag.max = 36, main = "ACF of Training Residuals")
pacf(r, lag.max = 36, main = "PACF of Training Residuals")
par(mfrow = c(1, 1))
dev.off()

# Approximate 95% confidence bounds: +/- 1.96 / sqrt(n)
bound = 1.96 / sqrt(length(r))
cat("Approximate 95% bounds: +/-", round(bound, 4), "\n")

# ACF and PACF at selected lags
acf_values = acf(r, lag.max = 36, plot = FALSE)
pacf_values = pacf(r, lag.max = 36, plot = FALSE)
lags = c(1, 2, 12, 24)
correlation_table = data.frame(
  Lag = lags,
  ACF = round(as.numeric(acf_values$acf[lags + 1]), 4),
  PACF = round(as.numeric(pacf_values$acf[lags]), 4)
)
print(correlation_table)
