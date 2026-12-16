# Data

## `STAT137_Gun_Sales_2000_2015.csv`

Monthly FBI NICS firearm background-check counts, January 2000 – December 2015, for four geographic series: U.S. `Totals`, Maryland, Missouri, and New Jersey (192 months each, 768 rows, no missing values).

| Column | Description |
|---|---|
| `state` | `Totals` (U.S. aggregate), `Maryland`, `Missouri`, or `New Jersey` |
| `year`, `month.num` | Calendar year and month |
| `handgun` | Handgun background checks |
| `longgun` | Long-gun background checks |
| `multiple_corrected` | Multiple-firearm checks (corrected) |

Estimated monthly firearm sales are constructed as

$$Y_t = 1.1\,(H_t + L_t) + 2\,M^*_t$$

following the method in Aisch & Keller, ["What Happens After Calls for New Gun Restrictions? Sales Go Up"](https://www.nytimes.com/interactive/2015/12/10/us/gun-sales-terrorism-obama-restrictions.html), *The New York Times* (2015, updated 2016). Background checks are a proxy for sales, not a count of completed transactions.

**Data notes**
- New Jersey `multiple_corrected` is 0 from November 2011 onward, which is likely a reporting change rather than true zeros.
- Maryland shows an extreme handgun spike in September 2013 (38,055 checks), just before the state's October 2013 gun-law deadline.
