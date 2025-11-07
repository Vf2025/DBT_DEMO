WITH cte AS
(
       SELECT to_timestamp(started_at)       AS started_at,
              date(to_timestamp(started_at))              AS date_started_at,
              hour(to_timestamp(started_at))    AS hour_started_at,
              --dayname(to_timestamp(started_at))            AS day_name,
              CASE
                     WHEN dayname(to_timestamp(started_at)) IN ('Sat',
                                                                'Sun') THEN 'WEEKEND'
                     ELSE 'BUSINESS DAY'
              END                             AS day_type,
              --month(to_timestamp(started_at)) AS date_month,
            --   CASE
            --          WHEN month(to_timestamp(started_at)) IN (12,1,2) THEN 'WINTER'
            --          WHEN month(to_timestamp(started_at)) IN (3,4,5) THEN 'SPRINT'
            --          WHEN month(to_timestamp(started_at)) IN (6,7,8) THEN 'SUMMER'
            --          ELSE 'AUTUMN'
            --   END AS season_year,
              {{get_season('STARTED_AT')}} as season_year
       FROM
{{ source('demo', 'bike') }}       WHERE  STARTED_AT != 'STARTED_AT' ) SELECT * FROM   CTE