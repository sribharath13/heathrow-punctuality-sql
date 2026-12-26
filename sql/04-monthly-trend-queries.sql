-- ============================================
-- Heathrow Project 1 — Stage 3: Monthly Trend (2026-12-26)
-- Sri's own queries, run in SSMS on real CAA 2025 monthly data
-- Database: HeathrowFlights database
-- Tables: m202501..m202512 (monthly staging) -> punctuality_monthly
--         -> punctuality_monthly_clean (77,837 rows)
-- Note: loader script for the 12 monthly files is
--       03-monthly-bulk-import.sql in this repo.
-- ============================================

-- DATA QUALITY FIX 1: two rows in m202505 stored '0.000000' in an
-- INT column (BULK INSERT quirk) — fixed before the clean build:
UPDATE m202505
SET previous_year_month_flights_matched = '0'
WHERE previous_year_month_flights_matched = '0.000000';
-- (2 rows affected)

-- DATA QUALITY FIX 2: two corrupt rows. The airline name
-- "WESTERN AIR CHARTER, INC, DBA JET EDGE" contains commas, and
-- BULK INSERT does not honour CSV quotes, so its values shifted
-- one column across (a 'D' landed in a numeric column).
-- Belfast charter rows — not needed for Heathrow analysis:
DELETE FROM punctuality_monthly
WHERE airline_name LIKE '"WESTERN AIR CHARTER%';
-- (2 rows affected)

-- CLEAN TABLE: staging (all text) -> typed clean table.
-- NULLIF turns empty strings into NULL before CAST.
-- Guard makes the script safe to re-run.
IF OBJECT_ID('dbo.punctuality_monthly_clean', 'U') IS NOT NULL
    DROP TABLE dbo.punctuality_monthly_clean;

SELECT
    source_month, run_date, reporting_period, reporting_airport,
    origin_destination_country, origin_destination, airline_name,
    arrival_departure, scheduled_charter,
    CAST(NULLIF(number_flights_matched, '') AS INT) AS number_flights_matched,
    CAST(NULLIF(actual_flights_unmatched, '') AS INT) AS actual_flights_unmatched,
    CAST(NULLIF(number_flights_cancelled, '') AS INT) AS number_flights_cancelled,
    CAST(NULLIF(flights_more_than_15_minutes_early_percent, '') AS DECIMAL(10,2)) AS flights_more_than_15_minutes_early_percent,
    CAST(NULLIF(flights_15_minutes_early_to_1_minute_early_percent, '') AS DECIMAL(10,2)) AS flights_15_minutes_early_to_1_minute_early_percent,
    CAST(NULLIF(flights_0_to_15_minutes_late_percent, '') AS DECIMAL(10,2)) AS flights_0_to_15_minutes_late_percent,
    CAST(NULLIF(flights_between_16_and_30_minutes_late_percent, '') AS DECIMAL(10,2)) AS flights_between_16_and_30_minutes_late_percent,
    CAST(NULLIF(flights_between_31_and_60_minutes_late_percent, '') AS DECIMAL(10,2)) AS flights_between_31_and_60_minutes_late_percent,
    CAST(NULLIF(flights_between_61_and_120_minutes_late_percent, '') AS DECIMAL(10,2)) AS flights_between_61_and_120_minutes_late_percent,
    CAST(NULLIF(flights_between_121_and_180_minutes_late_percent, '') AS DECIMAL(10,2)) AS flights_between_121_and_180_minutes_late_percent,
    CAST(NULLIF(flights_between_181_and_360_minutes_late_percent, '') AS DECIMAL(10,2)) AS flights_between_181_and_360_minutes_late_percent,
    CAST(NULLIF(flights_more_than_360_minutes_late_percent, '') AS DECIMAL(10,2)) AS flights_more_than_360_minutes_late_percent,
    CAST(NULLIF(flights_unmatched_percent, '') AS DECIMAL(10,2)) AS flights_unmatched_percent,
    CAST(NULLIF(flights_cancelled_percent, '') AS DECIMAL(10,2)) AS flights_cancelled_percent,
    CAST(NULLIF(average_delay_mins, '') AS DECIMAL(10,2)) AS average_delay_mins,
    CAST(NULLIF(previous_year_month_flights_matched, '') AS INT) AS previous_year_month_flights_matched,
    CAST(NULLIF(previous_year_month_early_to_15_mins_late_percent, '') AS DECIMAL(10,2)) AS previous_year_month_early_to_15_mins_late_percent,
    CAST(NULLIF(previous_year_month_average_delay, '') AS DECIMAL(10,2)) AS previous_year_month_average_delay
INTO dbo.punctuality_monthly_clean
FROM dbo.punctuality_monthly;
-- (77,837 rows affected) — verified with COUNT(*)

-- TREND 1: Heathrow flight-weighted delay by month
SELECT source_month,
       SUM(number_flights_matched) AS total_flights,
       SUM(number_flights_matched * average_delay_mins)
         / NULLIF(SUM(number_flights_matched), 0) AS weighted_delay
FROM punctuality_monthly_clean
WHERE reporting_airport = 'HEATHROW'
  AND average_delay_mins IS NOT NULL
GROUP BY source_month
ORDER BY source_month;
-- Result: Jul 202507 worst 18.52 | Sep 17.54 | Feb 202502 best 8.43

-- TREND 2: Heathrow cancellations by month
SELECT source_month,
       SUM(number_flights_matched) AS flights,
       SUM(number_flights_cancelled) AS cancelled,
       SUM(number_flights_cancelled) * 100.0
         / NULLIF(SUM(number_flights_matched)
                  + SUM(number_flights_cancelled), 0) AS cancel_pct
FROM punctuality_monthly_clean
WHERE reporting_airport = 'HEATHROW'
GROUP BY source_month
ORDER BY source_month;
-- Result: Mar 202503 spikes to 1,840 cancelled = 4.61%
-- (every other month 0.56–1.68%). Cause: Heathrow was closed on
-- 21 March 2025 by the substation fire — the data tells the story.
