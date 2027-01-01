SELECT
    c.customer_id,
    c.sex,
    c.age,
    c.education,
    c.marriage,
    f.age_group

FROM customers AS c

JOIN customer_features AS f
    ON c.customer_id = f.customer_id

ORDER BY c.customer_id;
