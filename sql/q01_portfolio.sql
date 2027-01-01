SELECT
    COUNT(*) AS total_customers,
    SUM(o.default_next_month) AS default_customers,
    COUNT(*) - SUM(o.default_next_month)
        AS non_default_customers,
    ROUND(
        100.0 * AVG(o.default_next_month),
        2
    ) AS default_rate_pct,
    SUM(c.limit_bal) AS total_credit_limit,
    ROUND(
        AVG(c.limit_bal),
        2
    ) AS average_credit_limit,
    ROUND(
        AVG(f.util_avg_6m) * 100,
        2
    ) AS average_utilisation_pct,
    SUM(f.ead) AS total_exposure,
    SUM(
        CASE
            WHEN o.default_next_month = 1
            THEN f.ead
            ELSE 0
        END
    ) AS defaulted_exposure

FROM customers AS c

INNER JOIN default_outcomes AS o
    ON c.customer_id = o.customer_id

INNER JOIN customer_features AS f
    ON c.customer_id = f.customer_id;
