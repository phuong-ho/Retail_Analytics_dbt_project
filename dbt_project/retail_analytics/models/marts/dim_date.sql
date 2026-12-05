
WITH date_spine AS (

    SELECT
        GENERATE_SERIES(
            '2016-01-01'::DATE,
            '2018-12-31'::DATE,
            '1 day'::INTERVAL
        )::DATE AS date_day

)

SELECT
    TO_CHAR(date_day, 'YYYYMMDD')::INTEGER AS date_key,
    date_day AS full_date,
    EXTRACT(YEAR FROM date_day)::INTEGER AS year,
    EXTRACT(QUARTER FROM date_day)::INTEGER AS quarter,
    EXTRACT(MONTH FROM date_day)::INTEGER AS month,
    TO_CHAR(date_day, 'Month') AS month_name,
    EXTRACT(WEEK FROM date_day)::INTEGER AS week_of_year,
    EXTRACT(DOW FROM date_day)::INTEGER AS day_of_week,
    TO_CHAR(date_day, 'Day') AS day_name,
    CASE
        WHEN EXTRACT(ISODOW FROM date_day) IN (6, 7)
        THEN TRUE
        ELSE FALSE
    END AS is_weekend

FROM date_spine
