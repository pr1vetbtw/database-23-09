SELECT
    s                          AS time_id,
    (s / 3600)::SMALLINT       AS hour,
    ((s % 3600) / 60)::SMALLINT AS minute,
    (s % 60)::SMALLINT         AS second
FROM generate_series(0, 86399) AS g(s)
