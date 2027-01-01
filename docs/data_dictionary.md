# Credit Card Risk Data Dictionary

Source: UCI Default of Credit Card Clients.

Records: 30,000. Variables: 81.

Currency: New Taiwan Dollars (NT$).

Observation period: April to September 2005.

The target represents next-month default.

| Variable | Data Type | Group | Description |
|---|---|---|---|
| customer_id | int64 | Original | Unique customer identifier. |
| limit_bal | int64 | Original | Assigned credit limit in NT dollars. |
| sex | int64 | Original | Recorded sex category: 1 or 2. |
| education | int64 | Original | Cleaned education category: 1 to 4. |
| marriage | int64 | Original | Cleaned marital status category: 1 to 3. |
| age | int64 | Original | Customer age in years. |
| pay_1 | int64 | Original | Original repayment status for September 2005. |
| pay_2 | int64 | Original | Original repayment status for August 2005. |
| pay_3 | int64 | Original | Original repayment status for July 2005. |
| pay_4 | int64 | Original | Original repayment status for June 2005. |
| pay_5 | int64 | Original | Original repayment status for May 2005. |
| pay_6 | int64 | Original | Original repayment status for April 2005. |
| bill_amt1 | int64 | Original | Statement balance for September 2005 in NT dollars. |
| bill_amt2 | int64 | Original | Statement balance for August 2005 in NT dollars. |
| bill_amt3 | int64 | Original | Statement balance for July 2005 in NT dollars. |
| bill_amt4 | int64 | Original | Statement balance for June 2005 in NT dollars. |
| bill_amt5 | int64 | Original | Statement balance for May 2005 in NT dollars. |
| bill_amt6 | int64 | Original | Statement balance for April 2005 in NT dollars. |
| pay_amt1 | int64 | Original | Payment amount for September 2005 in NT dollars. |
| pay_amt2 | int64 | Original | Payment amount for August 2005 in NT dollars. |
| pay_amt3 | int64 | Original | Payment amount for July 2005 in NT dollars. |
| pay_amt4 | int64 | Original | Payment amount for June 2005 in NT dollars. |
| pay_amt5 | int64 | Original | Payment amount for May 2005 in NT dollars. |
| pay_amt6 | int64 | Original | Payment amount for April 2005 in NT dollars. |
| default_next_month | int64 | Original | Target: 1 = default, 0 = no default. |
| util_1 | float64 | Engineered | Credit utilisation for September 2005, capped above at 3.0. |
| util_2 | float64 | Engineered | Credit utilisation for August 2005, capped above at 3.0. |
| util_3 | float64 | Engineered | Credit utilisation for July 2005, capped above at 3.0. |
| util_4 | float64 | Engineered | Credit utilisation for June 2005, capped above at 3.0. |
| util_5 | float64 | Engineered | Credit utilisation for May 2005, capped above at 3.0. |
| util_6 | float64 | Engineered | Credit utilisation for April 2005, capped above at 3.0. |
| util_avg_6m | float64 | Engineered | Average credit utilisation over six months. |
| util_max_6m | float64 | Engineered | Maximum credit utilisation over six months. |
| util_trend | float64 | Engineered | September utilisation minus April utilisation. |
| util_std_6m | float64 | Engineered | Standard deviation of monthly utilisation. |
| pay_ratio_1 | float64 | Engineered | Payment for September 2005 divided by the previous statement balance, capped at 5. |
| no_bill_1 | int64 | Engineered | Indicator of a non-positive previous statement balance for comparison 1. |
| pay_ratio_2 | float64 | Engineered | Payment for August 2005 divided by the previous statement balance, capped at 5. |
| no_bill_2 | int64 | Engineered | Indicator of a non-positive previous statement balance for comparison 2. |
| pay_ratio_3 | float64 | Engineered | Payment for July 2005 divided by the previous statement balance, capped at 5. |
| no_bill_3 | int64 | Engineered | Indicator of a non-positive previous statement balance for comparison 3. |
| pay_ratio_4 | float64 | Engineered | Payment for June 2005 divided by the previous statement balance, capped at 5. |
| no_bill_4 | int64 | Engineered | Indicator of a non-positive previous statement balance for comparison 4. |
| pay_ratio_5 | float64 | Engineered | Payment for May 2005 divided by the previous statement balance, capped at 5. |
| no_bill_5 | int64 | Engineered | Indicator of a non-positive previous statement balance for comparison 5. |
| pay_ratio_avg | float64 | Engineered | Average payment-to-prior-bill ratio. |
| pay_ratio_min | float64 | Engineered | Minimum payment-to-prior-bill ratio. |
| no_bill_count | int64 | Engineered | Count of non-positive prior bills across five comparisons. |
| pay_1_delay | int64 | Engineered | Positive repayment delay for September 2005. |
| pay_1_minus2_flag | int64 | Engineered | Indicator of repayment status -2 for September 2005. |
| pay_1_minus1_flag | int64 | Engineered | Indicator of repayment status -1 for September 2005. |
| pay_2_delay | int64 | Engineered | Positive repayment delay for August 2005. |
| pay_2_minus2_flag | int64 | Engineered | Indicator of repayment status -2 for August 2005. |
| pay_2_minus1_flag | int64 | Engineered | Indicator of repayment status -1 for August 2005. |
| pay_3_delay | int64 | Engineered | Positive repayment delay for July 2005. |
| pay_3_minus2_flag | int64 | Engineered | Indicator of repayment status -2 for July 2005. |
| pay_3_minus1_flag | int64 | Engineered | Indicator of repayment status -1 for July 2005. |
| pay_4_delay | int64 | Engineered | Positive repayment delay for June 2005. |
| pay_4_minus2_flag | int64 | Engineered | Indicator of repayment status -2 for June 2005. |
| pay_4_minus1_flag | int64 | Engineered | Indicator of repayment status -1 for June 2005. |
| pay_5_delay | int64 | Engineered | Positive repayment delay for May 2005. |
| pay_5_minus2_flag | int64 | Engineered | Indicator of repayment status -2 for May 2005. |
| pay_5_minus1_flag | int64 | Engineered | Indicator of repayment status -1 for May 2005. |
| pay_6_delay | int64 | Engineered | Positive repayment delay for April 2005. |
| pay_6_minus2_flag | int64 | Engineered | Indicator of repayment status -2 for April 2005. |
| pay_6_minus1_flag | int64 | Engineered | Indicator of repayment status -1 for April 2005. |
| months_delayed_6m | int64 | Engineered | Number of months with positive repayment delay. |
| max_delay_6m | int64 | Engineered | Maximum observed repayment delay. |
| total_delay_6m | int64 | Engineered | Sum of positive repayment status values. |
| recent_delay | int64 | Engineered | Indicator of September repayment delay. |
| delay_streak | int64 | Engineered | Consecutive delayed months ending in September. |
| delay_trend | int64 | Engineered | September positive delay minus April positive delay. |
| ead | int64 | Engineered | Positive September statement balance; proxy for exposure at default. |
| avg_bill_6m | float64 | Engineered | Average monthly statement balance. |
| avg_payment_6m | float64 | Engineered | Average monthly payment amount. |
| zero_payment_months | int64 | Engineered | Number of months with zero payment. |
| negative_bill_months | int64 | Engineered | Number of months with negative statement balance. |
| balance_trend | int64 | Engineered | September statement balance minus April statement balance. |
| age_group | category | Engineered | Customer age band for descriptive reporting. |
| limit_tier | category | Engineered | Portfolio credit limit quartile group for descriptive reporting. |
| utilisation_band | category | Engineered | September utilisation category. |