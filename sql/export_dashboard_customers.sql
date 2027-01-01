SELECT
    c.customer_id,
    c.limit_bal,
    c.sex,
    c.age,
    c.education,
    c.marriage,

    CASE c.sex
        WHEN 1 THEN 'Male'
        WHEN 2 THEN 'Female'
    END AS sex_label,

    CASE c.education
        WHEN 1 THEN 'Graduate School'
        WHEN 2 THEN 'University'
        WHEN 3 THEN 'High School'
        ELSE 'Other / Unknown'
    END AS education_label,

    CASE c.marriage
        WHEN 1 THEN 'Married'
        WHEN 2 THEN 'Single'
        ELSE 'Other / Unknown'
    END AS marriage_label,

    f.age_group,
    f.limit_tier,
    f.utilisation_band,
    f.util_1,
    f.util_avg_6m,
    f.util_max_6m,
    f.util_trend,
    f.pay_ratio_avg,
    f.months_delayed_6m,
    f.max_delay_6m,
    f.total_delay_6m,
    f.recent_delay,
    f.delay_streak,
    f.zero_payment_months,
    f.ead,

    o.default_next_month,

    CASE
        WHEN o.default_next_month = 1
            THEN 'Default'
        ELSE 'Non-Default'
    END AS default_status

FROM customers AS c

JOIN customer_features AS f
    ON c.customer_id = f.customer_id

JOIN default_outcomes AS o
    ON c.customer_id = o.customer_id

ORDER BY c.customer_id;
