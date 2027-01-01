WITH risk_segments AS (

    SELECT
        customer_id,
        utilisation_band,
        ead,

        CASE
            WHEN months_delayed_6m = 0
                THEN 'No delays'
            WHEN months_delayed_6m BETWEEN 1 AND 2
                THEN '1-2 months'
            WHEN months_delayed_6m BETWEEN 3 AND 4
                THEN '3-4 months'
            ELSE '5-6 months'
        END AS delinquency_group

    FROM customer_features
)

SELECT
    r.delinquency_group,
    r.utilisation_band,
    COUNT(*) AS customers,
    SUM(o.default_next_month) AS defaults,
    SUM(r.ead) AS total_exposure,

    ROUND(
        100.0 * AVG(o.default_next_month), 4
    ) AS default_rate_pct

FROM risk_segments AS r

JOIN default_outcomes AS o
    ON r.customer_id = o.customer_id

GROUP BY
    r.delinquency_group,
    r.utilisation_band

ORDER BY default_rate_pct DESC;
