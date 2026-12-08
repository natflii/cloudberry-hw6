-- HW6, team22
-- Перед выполнением CSV должен находиться по пути:
-- /srv/gpfdist/team22/taxi_small.csv
-- gpfdist должен быть доступен на team-05-en:8081.

DROP EXTERNAL TABLE IF EXISTS team22.team22_ext;
DROP TABLE IF EXISTS team22.team22_taxi;

CREATE EXTERNAL TABLE team22.team22_ext (
    pickup_day DATE,
    pickup_zone_id INTEGER,
    passenger_count NUMERIC,
    trip_distance NUMERIC,
    amount_cents INTEGER,
    vendor_id INTEGER,
    pickup_at TIMESTAMP,
    dropoff_at TIMESTAMP
)
LOCATION ('gpfdist://team-05-en:8081/team22/taxi_small.csv')
FORMAT 'CSV' (HEADER DELIMITER ',');

-- Контроль количества строк во внешней таблице.
SELECT COUNT(*) AS external_row_count
FROM team22.team22_ext;

CREATE TABLE team22.team22_taxi (
    pickup_day DATE,
    pickup_zone_id INTEGER,
    passenger_count NUMERIC,
    trip_distance NUMERIC,
    amount_cents INTEGER,
    vendor_id INTEGER,
    pickup_at TIMESTAMP,
    dropoff_at TIMESTAMP
)
DISTRIBUTED BY (pickup_zone_id);

-- Загрузить ровно один раз.
INSERT INTO team22.team22_taxi
SELECT *
FROM team22.team22_ext;

SELECT COUNT(*) AS internal_row_count
FROM team22.team22_taxi;
