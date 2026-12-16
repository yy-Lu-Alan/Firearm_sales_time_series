# =============================================================================
# arma_models.R
# Fit AR(2), MA(2), and ARMA(1,1) to the regression residuals, compare them
# by AIC and residual diagnostics, and select a final model.
# Requires: data.R, decomposition.R
# =============================================================================

# ---- Fit candidate models by maximum likelihood ----------------------------
# Residuals have mean ~0, so no extra mean parameter; integration order 0.
fit_ar2    = arima(r, order = c(2, 0, 0), include.mean = FALSE, method = "ML")
fit_ma2    = arima(r, order = c(0, 0, 2), include.mean = FALSE, method = "ML")
fit_arma11 = arima(r, order = c(1, 0, 1), include.mean = FALSE, method = "ML")

print(coef(fit_ar2))
print(coef(fit_ma2))
print(coef(fit_arma11))

model_results = data.frame(
  Model = c("AR(2)", "MA(2)", "ARMA(1,1)"),
  Innovation_Variance = c(fit_ar2$sigma2, fit_ma2$sigma2, fit_arma11$sigma2),
  AIC = c(fit_ar2$aic, fit_ma2$aic, fit_arma11$aic)
)
print(model_results)

# ---- Residual ACF of each candidate ----------------------------------------
png("Figures/fig5_arma_residual_acf.png", width = 2100, height = 700, res = 200)
par(mfrow = c(1, 3), mar = c(3.5, 3.5, 3, 0.8), mgp = c(2, 0.6, 0),
    cex.main = 1, cex.axis = 0.8, cex.lab = 0.9)
acf(residuals(fit_ar2),    lag.max = 24, main = "AR(2) Residual ACF")
acf(residuals(fit_ma2),    lag.max = 24, main = "MA(2) Residual ACF")
acf(residuals(fit_arma11), lag.max = 24, main = "ARMA(1,1) Residual ACF")
par(mfrow = c(1, 1))
dev.off()

# ---- Ljung-Box test at lag 24 (df = 24 - (p + q) = 22) ---------------------
lb_ar   = Box.test(residuals(fit_ar2),    lag = 24, type = "Ljung-Box", fitdf = 2)
lb_ma   = Box.test(residuals(fit_ma2),    lag = 24, type = "Ljung-Box", fitdf = 2)
lb_arma = Box.test(residuals(fit_arma11), lag = 24, type = "Ljung-Box", fitdf = 2)

diagnostics = data.frame(
  Model = c("AR(2)", "MA(2)", "ARMA(1,1)"),
  AIC = c(AIC(fit_ar2), AIC(fit_ma2), AIC(fit_arma11)),
  Statistic = c(lb_ar$statistic, lb_ma$statistic, lb_arma$statistic),
  DF = c(lb_ar$parameter, lb_ma$parameter, lb_arma$parameter),
  P_value = c(lb_ar$p.value, lb_ma$p.value, lb_arma$p.value)
)
print(diagnostics, digits = 5)

# ---- Final model: ARMA(1,1) (lowest AIC, passes Ljung-Box) -----------------
final_fit = fit_arma11
e = as.numeric(residuals(final_fit))

png("Figures/fig6_arma11_residuals.png", width = 1800, height = 900, res = 200)
plot(train$t, e, type = "l",
     xlab = "Time (months since January 2000)",
     ylab = "Model residual (estimated firearms)",
     main = "ARMA(1,1) Model Residuals", col = "steelblue")
abline(h = 0, lty = 2)
dev.off()

# Largest remaining residuals: spikes the model cannot explain
spikes = data.frame(Year = train$year, Month = train$month.num, Residual = e)
print(head(spikes[order(abs(spikes$Residual), decreasing = TRUE), ], 5))
