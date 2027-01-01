WITH session_days AS (
    SELECT
        user_id,
        DATE(session_start) AS visit_day,
        MIN(DATE(session_start)) OVER (PARTITION BY user_id) AS first_day
    FROM user_sessions
    WHERE user_id IS NOT NULL
      AND session_start IS NOT NULL
),
user_retention AS (
    SELECT
        user_id,
        MAX(
            CASE
                WHEN visit_day > first_day
                 AND DATEDIFF(visit_day, first_day) <= 90
                THEN 1
                ELSE 0
            END
        ) AS is_retained
    FROM session_days
    GROUP BY user_id
)
SELECT
    -- SUM(is_retained) AS retained_users,
    -- COUNT(*) AS total_users,
    -- SUM(is_retained) / NULLIF(COUNT(*), 0) AS retention_share
round(sum(is_retained)*1.0/nullif(count(*),0),3) as retention_rate
FROM user_retention;
