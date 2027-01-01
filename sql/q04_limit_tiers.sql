SELECT
    f.limit_tier,
    COUNT(*) AS customers,
    SUM(o.default_next_month) AS defaults,
    ROUND(
        100.0 * AVG(o.default_next_month), 4
    ) AS default_rate_pct,
    ROUND(AVG(c.limit_bal), 2)
        AS average_credit_limit,
    SUM(f.ead) AS total_exposure

FROM customers AS c

JOIN customer_features AS f
    ON c.customer_id = f.customer_id

JOIN default_outcomes AS o
    ON c.customer_id = o.customer_id

GROUP BY f.limit_tier

ORDER BY f.limit_tier;
