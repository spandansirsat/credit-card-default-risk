WITH delinquency AS (

    SELECT
        customer_id,
        SUM(
            CASE WHEN pay_status > 0
            THEN 1 ELSE 0 END
        ) AS months_delayed

    FROM repayment_status

    GROUP BY customer_id
)

SELECT
    d.months_delayed,
    COUNT(*) AS customers,
    SUM(o.default_next_month) AS defaults,
    ROUND(
        100.0 * AVG(o.default_next_month), 4
    ) AS default_rate_pct

FROM delinquency AS d

JOIN default_outcomes AS o
    ON d.customer_id = o.customer_id

GROUP BY d.months_delayed

ORDER BY d.months_delayed;
