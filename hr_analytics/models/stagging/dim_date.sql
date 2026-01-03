SELECT 
    day AS date_day,
    EXTRACT(DAYOFWEEK FROM day) AS day_of_week,
    EXTRACT(WEEK FROM day) AS week_number,
    EXTRACT(MONTH FROM day) AS month_number,
    EXTRACT(YEAR FROM day) AS year_number,
    FORMAT_DATE('%A', day) AS day_name,
    FORMAT_DATE('%B', day) AS month_name,
    'Monthly' AS date_granularity
FROM
    UNNEST(GENERATE_DATE_ARRAY(DATE('1993-01-01'), DATE('2027-01-01'), INTERVAL 1 MONTH)) AS day