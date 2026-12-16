# =============================================================================
# eda.R
# Time series plot of estimated U.S. sales and monthly seasonality.
# Requires: data.R
# =============================================================================

# ---- Time series plot (2000-2015) ------------------------------------------
Y = ts(us$y, start = c(2000, 1), frequency = 12)

png("Figures/fig1_us_sales_timeseries.png", width = 1800, height = 900, res = 200)
plot(Y, xlab = "Year", ylab = "Estimated firearms per month",
     main = "Estimated Monthly U.S. Firearm Sales, 2000-2015",
     col = "skyblue", lwd = 1.5)
dev.off()

# Months with the highest estimated sales
print(head(us[order(us$y, decreasing = TRUE), c("year", "month.num", "y")]))

# ---- Seasonality: distribution by calendar month (training data only) -----
png("Figures/fig2_monthly_boxplot.png", width = 1800, height = 900, res = 200)
boxplot(y ~ month, data = train, names = month.abb,
        xlab = "Calendar Month", ylab = "Estimated firearms per month",
        main = "Estimated Monthly Sales by Calendar Month (2000-2014)",
        col = "skyblue", cex.axis = 0.8)
dev.off()

# Mean and median by month
calc_func = function(x) {
  c(mean = mean(x), median = median(x))
}
print(aggregate(y ~ month, data = train, FUN = calc_func))
