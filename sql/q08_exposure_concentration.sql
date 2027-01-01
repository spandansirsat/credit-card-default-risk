WITH exposure_summary AS (

    SELECT
        f.limit_tier,
        COUNT(*) AS customers,
        SUM(f.ead) AS total_exposure,

        SUM(
            CASE
                WHEN o.default_next_month = 1
                THEN f.ead
                ELSE 0
            END
        ) AS defaulted_exposure

    FROM customer_features AS f

    JOIN default_outcomes AS o
        ON f.customer_id = o.customer_id

    GROUP BY f.limit_tier
)

SELECT
    limit_tier,
    customers,
    total_exposure,
    defaulted_exposure,

    ROUND(
        100.0 * total_exposure
        / SUM(total_exposure) OVER (), 2
    ) AS portfolio_exposure_share_pct,

    ROUND(
        100.0 * defaulted_exposure
        / NULLIF(total_exposure, 0), 2
    ) AS defaulted_exposure_share_pct,

    DENSE_RANK() OVER (
        ORDER BY total_exposure DESC
    ) AS exposure_rank

FROM exposure_summary

ORDER BY exposure_rank;
