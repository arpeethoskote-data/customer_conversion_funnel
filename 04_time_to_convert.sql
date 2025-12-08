SELECT 
    u.user_id,
    MIN(CASE WHEN e.event = 'verify' THEN event_time END) 
        - u.signup_date AS time_to_verify,
    MIN(CASE WHEN e.event = 'activate' THEN event_time END) 
        - MIN(CASE WHEN e.event = 'verify' THEN event_time END) AS time_verify_to_activate,
    MIN(CASE WHEN e.event = 'purchase' THEN event_time END) 
        - MIN(CASE WHEN e.event = 'activate' THEN event_time END) AS time_activate_to_purchase
FROM users u
LEFT JOIN events e ON u.user_id = e.user_id
GROUP BY u.user_id;
