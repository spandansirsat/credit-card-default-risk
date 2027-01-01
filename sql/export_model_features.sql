WITH bills_wide AS (

    SELECT
        customer_id,
        
    MAX(
        CASE WHEN month = '2005-09'
        THEN bill_amount END
    ) AS bill_amt1
    ,

    MAX(
        CASE WHEN month = '2005-08'
        THEN bill_amount END
    ) AS bill_amt2
    ,

    MAX(
        CASE WHEN month = '2005-07'
        THEN bill_amount END
    ) AS bill_amt3
    ,

    MAX(
        CASE WHEN month = '2005-06'
        THEN bill_amount END
    ) AS bill_amt4
    ,

    MAX(
        CASE WHEN month = '2005-05'
        THEN bill_amount END
    ) AS bill_amt5
    ,

    MAX(
        CASE WHEN month = '2005-04'
        THEN bill_amount END
    ) AS bill_amt6
    

    FROM monthly_bills

    GROUP BY customer_id
),

payments_wide AS (

    SELECT
        customer_id,
        
    MAX(
        CASE WHEN month = '2005-09'
        THEN payment_amount END
    ) AS pay_amt1
    ,

    MAX(
        CASE WHEN month = '2005-08'
        THEN payment_amount END
    ) AS pay_amt2
    ,

    MAX(
        CASE WHEN month = '2005-07'
        THEN payment_amount END
    ) AS pay_amt3
    ,

    MAX(
        CASE WHEN month = '2005-06'
        THEN payment_amount END
    ) AS pay_amt4
    ,

    MAX(
        CASE WHEN month = '2005-05'
        THEN payment_amount END
    ) AS pay_amt5
    ,

    MAX(
        CASE WHEN month = '2005-04'
        THEN payment_amount END
    ) AS pay_amt6
    

    FROM monthly_payments

    GROUP BY customer_id
),

repayment_wide AS (

    SELECT
        customer_id,
        
    MAX(
        CASE WHEN month = '2005-09'
        THEN pay_status END
    ) AS pay_1
    ,

    MAX(
        CASE WHEN month = '2005-08'
        THEN pay_status END
    ) AS pay_2
    ,

    MAX(
        CASE WHEN month = '2005-07'
        THEN pay_status END
    ) AS pay_3
    ,

    MAX(
        CASE WHEN month = '2005-06'
        THEN pay_status END
    ) AS pay_4
    ,

    MAX(
        CASE WHEN month = '2005-05'
        THEN pay_status END
    ) AS pay_5
    ,

    MAX(
        CASE WHEN month = '2005-04'
        THEN pay_status END
    ) AS pay_6
    

    FROM repayment_status

    GROUP BY customer_id
)

SELECT
    c.customer_id,
    c.limit_bal,
    b.bill_amt1,
b.bill_amt2,
b.bill_amt3,
b.bill_amt4,
b.bill_amt5,
b.bill_amt6,
p.pay_amt1,
p.pay_amt2,
p.pay_amt3,
p.pay_amt4,
p.pay_amt5,
p.pay_amt6,
r.pay_1,
r.pay_2,
r.pay_3,
r.pay_4,
r.pay_5,
r.pay_6,
    f."util_1",
f."util_2",
f."util_3",
f."util_4",
f."util_5",
f."util_6",
f."util_avg_6m",
f."util_max_6m",
f."util_trend",
f."util_std_6m",
f."pay_ratio_1",
f."no_bill_1",
f."pay_ratio_2",
f."no_bill_2",
f."pay_ratio_3",
f."no_bill_3",
f."pay_ratio_4",
f."no_bill_4",
f."pay_ratio_5",
f."no_bill_5",
f."pay_ratio_avg",
f."pay_ratio_min",
f."no_bill_count",
f."pay_1_delay",
f."pay_1_minus2_flag",
f."pay_1_minus1_flag",
f."pay_2_delay",
f."pay_2_minus2_flag",
f."pay_2_minus1_flag",
f."pay_3_delay",
f."pay_3_minus2_flag",
f."pay_3_minus1_flag",
f."pay_4_delay",
f."pay_4_minus2_flag",
f."pay_4_minus1_flag",
f."pay_5_delay",
f."pay_5_minus2_flag",
f."pay_5_minus1_flag",
f."pay_6_delay",
f."pay_6_minus2_flag",
f."pay_6_minus1_flag",
f."months_delayed_6m",
f."max_delay_6m",
f."total_delay_6m",
f."recent_delay",
f."delay_streak",
f."delay_trend",
f."ead",
f."avg_bill_6m",
f."avg_payment_6m",
f."zero_payment_months",
f."negative_bill_months",
f."balance_trend",
    o.default_next_month

FROM customers AS c

JOIN bills_wide AS b
    ON c.customer_id = b.customer_id

JOIN payments_wide AS p
    ON c.customer_id = p.customer_id

JOIN repayment_wide AS r
    ON c.customer_id = r.customer_id

JOIN customer_features AS f
    ON c.customer_id = f.customer_id

JOIN default_outcomes AS o
    ON c.customer_id = o.customer_id

ORDER BY c.customer_id;
