SELECT ROUND(COUNT(a.player_id) / COUNT(*), 2) AS fraction
FROM (
    SELECT player_id, MIN(event_date) AS first_login
    FROM Activity
    GROUP BY player_id
) AS first_day
LEFT JOIN Activity a
    ON a.player_id = first_day.player_id
    AND a.event_date = DATE_ADD(first_day.first_login, INTERVAL 1 DAY);