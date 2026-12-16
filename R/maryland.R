# =============================================================================
# maryland.R
# Estimated monthly gun sales in Maryland around the 2013 gun-control law
# (approved May 2013, effective deadline October 2013).
# Descriptive only: this before/after comparison does not establish causation.
# Requires: data.R
# =============================================================================

md = subset(raw_data, state == "Maryland")
md = md[order(md$year, md$month.num), ]
md$y = 1.1 * (md$handgun + md$longgun) + 2 * md$multiple_corrected

Y_md = ts(md$y, start = c(2000, 1), frequency = 12)
Y_event = window(Y_md, start = c(2012, 1), end = c(2014, 12))

png("Figures/fig8_maryland_2012_2014.png", width = 1800, height = 1000, res = 200)
plot(Y_event, xlab = "Year", ylab = "Estimated gun sales per month",
     main = "Estimated Gun Sales in Maryland, 2012-2014", col = "blue")
abline(v = 2013 + 4/12, col = "red", lty = 2)  # May 2013: policy approval
abline(v = 2013 + 9/12, col = "red", lty = 2)  # October 2013: deadline
legend("topleft",
       legend = c("Policy approval: May 2013", "Deadline: October 2013"),
       col = c("red", "red"), lty = 2, cex = 0.8, bty = "n")
dev.off()
