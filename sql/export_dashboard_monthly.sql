SELECT
    b.customer_id,
    b.month,
    b.month || '-01' AS month_start,
    b.bill_amount,
    p.payment_amount,
    r.pay_status,

    CASE
        WHEN r.pay_status > 0 THEN 1
        ELSE 0
    END AS delinquency_flag,

    CASE
        WHEN b.bill_amount < 0 THEN 1
        ELSE 0
    END AS negative_balance_flag,

    CASE
        WHEN p.payment_amount = 0 THEN 1
        ELSE 0
    END AS zero_payment_flag

FROM monthly_bills AS b

JOIN monthly_payments AS p
    ON b.customer_id = p.customer_id
    AND b.month = p.month

JOIN repayment_status AS r
    ON b.customer_id = r.customer_id
    AND b.month = r.month

ORDER BY b.customer_id, b.month;
