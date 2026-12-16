# =============================================================================
# forecast.R
# Out-of-sample forecasts for January-December 2015, made at the end of 2014.
# Project model:  trend + month effects (regression) + ARMA(1,1) residual forecast
# Benchmark:      same-month seasonal naive (use the 2014 value for each month)
# Requires: data.R, decomposition.R, arma_models.R
# =============================================================================

# ---- Project model forecast ------------------------------------------------
level     = predict(trend_fit, newdata = test[c("t", "month")])  # trend + season
remainder = predict(final_fit, n.ahead = 12)$pred                 # ARMA(1,1)
model_forecast = as.numeric(level) + as.numeric(remainder)

# ---- Same-month benchmark --------------------------------------------------
last_year = subset(train, year == 2014)
stopifnot(all(last_year$month.num == test$month.num))  # months must line up
benchmark_forecast = last_year$y

forecast_table = data.frame(
  Month = month.abb[test$month.num],
  Trend_Seasonal = as.numeric(level),
  Residual_Forecast = as.numeric(remainder),
  Project_Model = model_forecast,
  Same_Month_Benchmark = benchmark_forecast
)
print(forecast_table)

# ---- Actual vs. forecasted sales in 2015 -----------------------------------
actual = test$y

png("Figures/fig7_forecast_2015.png", width = 1800, height = 1000, res = 200)
matplot(1:12, cbind(actual, model_forecast, benchmark_forecast) / 1e6,
        type = "l", lty = c(1, 2, 3), lwd = 1.5,
        col = c("black", "red", "blue"), xaxt = "n",
        xlab = "Calendar Month (2015)", ylab = "Estimated Firearms (Millions)",
        main = "Actual vs. Forecasted Sales in 2015")
axis(1, at = 1:12, labels = month.abb)
legend("topleft",
       legend = c("Actual", "Project Model", "Same-Month Benchmark"),
       col = c("black", "red", "blue"), lty = c(1, 2, 3), lwd = 1.5,
       bty = "n", cex = 0.8)
dev.off()

# ---- Forecast accuracy: MAE and RMSE ---------------------------------------
error_model     = actual - model_forecast
error_benchmark = actual - benchmark_forecast

accuracy = data.frame(
  Method = c("Project Model", "Same-Month Benchmark"),
  MAE  = c(mean(abs(error_model)), mean(abs(error_benchmark))),
  RMSE = c(sqrt(mean(error_model^2)), sqrt(mean(error_benchmark^2)))
)
print(accuracy)

# ---- Which month drives the RMSE? ------------------------------------------
error_analysis = data.frame(
  Month = month.abb[test$month.num],
  Model_Error = error_model,
  Benchmark_Error = error_benchmark,
  Model_Squared_Error_Pct     = 100 * error_model^2 / sum(error_model^2),
  Benchmark_Squared_Error_Pct = 100 * error_benchmark^2 / sum(error_benchmark^2)
)
print(error_analysis[12, ])  # December
