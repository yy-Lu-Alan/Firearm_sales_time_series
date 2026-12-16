# =============================================================================
# data.R
# Read the data, construct estimated monthly sales Y_t for the U.S. total,
# and split into training (2000-2014) and test (2015) sets.
# Run all scripts from the repository root (e.g. via R/run_all.R).
# =============================================================================

raw_data = read.csv("Dataset/STAT137_Gun_Sales_2000_2015.csv")
dir.create("Figures", showWarnings = FALSE)

cat("Rows x columns:", dim(raw_data), "| Missing values:", sum(is.na(raw_data)), "\n")

# Estimated sales: Y_t = 1.1 (H_t + L_t) + 2 M*_t
us = subset(raw_data, state == "Totals")
us = us[order(us$year, us$month.num), ]
us$t = seq_len(nrow(us))
us$y = 1.1 * (us$handgun + us$longgun) + 2 * us$multiple_corrected
us$month = factor(us$month.num, levels = 1:12)

# Train on 2000-2014, hold out 2015 for out-of-sample evaluation
train = subset(us, year <= 2014)
test  = subset(us, year == 2015)
cat("Training months:", nrow(train), "| Test months:", nrow(test), "\n")
