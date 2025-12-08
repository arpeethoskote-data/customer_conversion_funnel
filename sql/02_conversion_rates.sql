WITH steps AS (
    SELECT 
        u.user_id,
        MIN(CASE WHEN e.event = 'verify' THEN 1 END) AS verified,
        MIN(CASE WHEN e.event = 'activate' THEN 1 END) AS activated,
        MIN(CASE WHEN e.event = 'purchase' THEN 1 END) AS purchased
    FROM users u
    LEFT JOIN events e 
        ON u.user_id = e.user_id
    GROUP BY u.user_id
)
SELECT
    COUNT(*) AS total_users,
    SUM(verified) AS verified_users,
    SUM(activated) AS activated_users,
    SUM(purchased) AS purchased_users,
    ROUND(SUM(verified)*100.0 / COUNT(*),2) AS signup_to_verify,
    ROUND(SUM(activated)*100.0 / SUM(verified),2) AS verify_to_activate,
    ROUND(SUM(purchased)*100.0 / SUM(activated),2) AS activate_to_purchase
FROM steps;
