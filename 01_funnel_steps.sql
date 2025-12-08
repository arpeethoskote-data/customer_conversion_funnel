SELECT 
    u.user_id,
    MIN(CASE WHEN e.event = 'verify' THEN 1 END) AS verified,
    MIN(CASE WHEN e.event = 'activate' THEN 1 END) AS activated,
    MIN(CASE WHEN e.event = 'purchase' THEN 1 END) AS purchased
FROM users u
LEFT JOIN events e 
    ON u.user_id = e.user_id
GROUP BY u.user_id;
