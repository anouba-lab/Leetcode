# Write your MySQL query statement below
WITH tab_a AS (
    SELECT
        player_id,
        MIN(event_date) AS first_login
    FROM Activity
    GROUP BY player_id
), final_base AS (  
    SELECT
        COUNT(a.player_id) AS player_next
    FROM Activity a JOIN tab_a t ON a.player_id = t.player_id
    WHERE DATEDIFF(a.event_date, t.first_login) = 1
)
SELECT
    ROUND( (player_next * 1.0/ (SELECT COUNT(DISTINCT player_id) FROM Activity)), 2) AS fraction
FROM final_base;