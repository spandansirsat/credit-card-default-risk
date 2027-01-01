SELECT
    f.utilisation_band,
    COUNT(*) AS customers,
    SUM(o.default_next_month) AS defaults,
    ROUND(
        100.0 * AVG(o.default_next_month), 4
    ) AS default_rate_pct,
    SUM(f.ead) AS total_exposure

FROM customer_features AS f

JOIN default_outcomes AS o
    ON f.customer_id = o.customer_id

GROUP BY f.utilisation_band

ORDER BY default_rate_pct DESC;
