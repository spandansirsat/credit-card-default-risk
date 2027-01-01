SELECT
    r.pay_status AS recent_pay_status,
    COUNT(*) AS customers,
    SUM(o.default_next_month) AS defaults,

    ROUND(
        100.0 * AVG(o.default_next_month), 4
    ) AS default_rate_pct

FROM repayment_status AS r

JOIN default_outcomes AS o
    ON r.customer_id = o.customer_id

WHERE r.month = '2005-09'

GROUP BY r.pay_status

ORDER BY r.pay_status;
