# Write your MySQL query statement below
WITH tab_a AS (
    SELECT
        player_id,
        MIN(event_date) AS first_login
    FROM Activity
    GROUP BY 1
)
SELECT
    ROUND( COUNT(DISTINCT a.player_id)/COUNT(t.player_id), 2) AS fraction
FROM tab_a t LEFT JOIN Activity a 
    ON t.player_id = a.player_id
    AND DATEDIFF(a.event_date, t.first_login) = 1;
