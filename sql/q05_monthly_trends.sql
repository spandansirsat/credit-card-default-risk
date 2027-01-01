SELECT
    b.month,
    COUNT(*) AS customers,
    SUM(b.bill_amount) AS total_bill_amount,
    SUM(p.payment_amount) AS total_payment_amount,

    SUM(
        CASE WHEN r.pay_status > 0
        THEN 1 ELSE 0 END
    ) AS delinquent_customers,

    ROUND(
        100.0 * AVG(
            CASE WHEN r.pay_status > 0
            THEN 1 ELSE 0 END
        ), 4
    ) AS delinquency_rate_pct

FROM monthly_bills AS b

JOIN monthly_payments AS p
    ON b.customer_id = p.customer_id
    AND b.month = p.month

JOIN repayment_status AS r
    ON b.customer_id = r.customer_id
    AND b.month = r.month

GROUP BY b.month

ORDER BY b.month;
