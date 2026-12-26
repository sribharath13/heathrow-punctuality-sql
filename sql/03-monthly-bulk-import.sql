/* ============================================================
   Project 1 - Stage 3: Monthly Trend
   One script loads ALL 12 monthly CAA 2025 files.
   Run in SSMS connected to (local)\TEW_SQLEXPRESS
   with the Heathrow database selected.
   Files are read from C:\HeathrowData\ (copied there by Muse).
   ============================================================ */
USE [Heathrow flights database];
GO

IF OBJECT_ID('dbo.m202501', 'U') IS NOT NULL DROP TABLE dbo.m202501;
CREATE TABLE dbo.m202501 (
    run_date NVARCHAR(255) NULL,
    reporting_period NVARCHAR(255) NULL,
    reporting_airport NVARCHAR(255) NULL,
    origin_destination_country NVARCHAR(255) NULL,
    origin_destination NVARCHAR(255) NULL,
    airline_name NVARCHAR(255) NULL,
    arrival_departure NVARCHAR(255) NULL,
    scheduled_charter NVARCHAR(255) NULL,
    number_flights_matched NVARCHAR(255) NULL,
    actual_flights_unmatched NVARCHAR(255) NULL,
    number_flights_cancelled NVARCHAR(255) NULL,
    flights_more_than_15_minutes_early_percent NVARCHAR(255) NULL,
    flights_15_minutes_early_to_1_minute_early_percent NVARCHAR(255) NULL,
    flights_0_to_15_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_16_and_30_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_31_and_60_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_61_and_120_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_121_and_180_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_181_and_360_minutes_late_percent NVARCHAR(255) NULL,
    flights_more_than_360_minutes_late_percent NVARCHAR(255) NULL,
    flights_unmatched_percent NVARCHAR(255) NULL,
    flights_cancelled_percent NVARCHAR(255) NULL,
    average_delay_mins NVARCHAR(255) NULL,
    previous_year_month_flights_matched NVARCHAR(255) NULL,
    previous_year_month_early_to_15_mins_late_percent NVARCHAR(255) NULL,
    previous_year_month_average_delay NVARCHAR(255) NULL
);
BULK INSERT dbo.m202501
FROM 'C:\HeathrowData\202501-full-analysis-arrival-departure.csv'
WITH (FIRSTROW = 2, LASTROW = 5355, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0d0a', TABLOCK);

IF OBJECT_ID('dbo.m202502', 'U') IS NOT NULL DROP TABLE dbo.m202502;
CREATE TABLE dbo.m202502 (
    run_date NVARCHAR(255) NULL,
    reporting_period NVARCHAR(255) NULL,
    reporting_airport NVARCHAR(255) NULL,
    origin_destination_country NVARCHAR(255) NULL,
    origin_destination NVARCHAR(255) NULL,
    airline_name NVARCHAR(255) NULL,
    arrival_departure NVARCHAR(255) NULL,
    scheduled_charter NVARCHAR(255) NULL,
    number_flights_matched NVARCHAR(255) NULL,
    actual_flights_unmatched NVARCHAR(255) NULL,
    number_flights_cancelled NVARCHAR(255) NULL,
    flights_more_than_15_minutes_early_percent NVARCHAR(255) NULL,
    flights_15_minutes_early_to_1_minute_early_percent NVARCHAR(255) NULL,
    flights_0_to_15_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_16_and_30_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_31_and_60_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_61_and_120_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_121_and_180_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_181_and_360_minutes_late_percent NVARCHAR(255) NULL,
    flights_more_than_360_minutes_late_percent NVARCHAR(255) NULL,
    flights_unmatched_percent NVARCHAR(255) NULL,
    flights_cancelled_percent NVARCHAR(255) NULL,
    average_delay_mins NVARCHAR(255) NULL,
    previous_year_month_flights_matched NVARCHAR(255) NULL,
    previous_year_month_early_to_15_mins_late_percent NVARCHAR(255) NULL,
    previous_year_month_average_delay NVARCHAR(255) NULL
);
BULK INSERT dbo.m202502
FROM 'C:\HeathrowData\202502-full-analysis-arrival-departure.csv'
WITH (FIRSTROW = 2, LASTROW = 5369, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0d0a', TABLOCK);

IF OBJECT_ID('dbo.m202503', 'U') IS NOT NULL DROP TABLE dbo.m202503;
CREATE TABLE dbo.m202503 (
    run_date NVARCHAR(255) NULL,
    reporting_period NVARCHAR(255) NULL,
    reporting_airport NVARCHAR(255) NULL,
    origin_destination_country NVARCHAR(255) NULL,
    origin_destination NVARCHAR(255) NULL,
    airline_name NVARCHAR(255) NULL,
    arrival_departure NVARCHAR(255) NULL,
    scheduled_charter NVARCHAR(255) NULL,
    number_flights_matched NVARCHAR(255) NULL,
    actual_flights_unmatched NVARCHAR(255) NULL,
    number_flights_cancelled NVARCHAR(255) NULL,
    flights_more_than_15_minutes_early_percent NVARCHAR(255) NULL,
    flights_15_minutes_early_to_1_minute_early_percent NVARCHAR(255) NULL,
    flights_0_to_15_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_16_and_30_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_31_and_60_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_61_and_120_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_121_and_180_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_181_and_360_minutes_late_percent NVARCHAR(255) NULL,
    flights_more_than_360_minutes_late_percent NVARCHAR(255) NULL,
    flights_unmatched_percent NVARCHAR(255) NULL,
    flights_cancelled_percent NVARCHAR(255) NULL,
    average_delay_mins NVARCHAR(255) NULL,
    previous_year_month_flights_matched NVARCHAR(255) NULL,
    previous_year_month_early_to_15_mins_late_percent NVARCHAR(255) NULL,
    previous_year_month_average_delay NVARCHAR(255) NULL
);
BULK INSERT dbo.m202503
FROM 'C:\HeathrowData\202503-full-analysis-arrival-departure.csv'
WITH (FIRSTROW = 2, LASTROW = 6189, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0d0a', TABLOCK);

IF OBJECT_ID('dbo.m202504', 'U') IS NOT NULL DROP TABLE dbo.m202504;
CREATE TABLE dbo.m202504 (
    run_date NVARCHAR(255) NULL,
    reporting_period NVARCHAR(255) NULL,
    reporting_airport NVARCHAR(255) NULL,
    origin_destination_country NVARCHAR(255) NULL,
    origin_destination NVARCHAR(255) NULL,
    airline_name NVARCHAR(255) NULL,
    arrival_departure NVARCHAR(255) NULL,
    scheduled_charter NVARCHAR(255) NULL,
    number_flights_matched NVARCHAR(255) NULL,
    actual_flights_unmatched NVARCHAR(255) NULL,
    number_flights_cancelled NVARCHAR(255) NULL,
    flights_more_than_15_minutes_early_percent NVARCHAR(255) NULL,
    flights_15_minutes_early_to_1_minute_early_percent NVARCHAR(255) NULL,
    flights_0_to_15_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_16_and_30_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_31_and_60_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_61_and_120_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_121_and_180_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_181_and_360_minutes_late_percent NVARCHAR(255) NULL,
    flights_more_than_360_minutes_late_percent NVARCHAR(255) NULL,
    flights_unmatched_percent NVARCHAR(255) NULL,
    flights_cancelled_percent NVARCHAR(255) NULL,
    average_delay_mins NVARCHAR(255) NULL,
    previous_year_month_flights_matched NVARCHAR(255) NULL,
    previous_year_month_early_to_15_mins_late_percent NVARCHAR(255) NULL,
    previous_year_month_average_delay NVARCHAR(255) NULL
);
BULK INSERT dbo.m202504
FROM 'C:\HeathrowData\202504-full-analysis-arrival-departure.csv'
WITH (FIRSTROW = 2, LASTROW = 6363, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0d0a', TABLOCK);

IF OBJECT_ID('dbo.m202505', 'U') IS NOT NULL DROP TABLE dbo.m202505;
CREATE TABLE dbo.m202505 (
    run_date NVARCHAR(255) NULL,
    reporting_period NVARCHAR(255) NULL,
    reporting_airport NVARCHAR(255) NULL,
    origin_destination_country NVARCHAR(255) NULL,
    origin_destination NVARCHAR(255) NULL,
    airline_name NVARCHAR(255) NULL,
    arrival_departure NVARCHAR(255) NULL,
    scheduled_charter NVARCHAR(255) NULL,
    number_flights_matched NVARCHAR(255) NULL,
    actual_flights_unmatched NVARCHAR(255) NULL,
    number_flights_cancelled NVARCHAR(255) NULL,
    flights_more_than_15_minutes_early_percent NVARCHAR(255) NULL,
    flights_15_minutes_early_to_1_minute_early_percent NVARCHAR(255) NULL,
    flights_0_to_15_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_16_and_30_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_31_and_60_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_61_and_120_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_121_and_180_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_181_and_360_minutes_late_percent NVARCHAR(255) NULL,
    flights_more_than_360_minutes_late_percent NVARCHAR(255) NULL,
    flights_unmatched_percent NVARCHAR(255) NULL,
    flights_cancelled_percent NVARCHAR(255) NULL,
    average_delay_mins NVARCHAR(255) NULL,
    previous_year_month_flights_matched NVARCHAR(255) NULL,
    previous_year_month_early_to_15_mins_late_percent NVARCHAR(255) NULL,
    previous_year_month_average_delay NVARCHAR(255) NULL
);
BULK INSERT dbo.m202505
FROM 'C:\HeathrowData\202505-full-analysis-arrival-departure.csv'
WITH (FIRSTROW = 2, LASTROW = 7055, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0d0a', TABLOCK);

IF OBJECT_ID('dbo.m202506', 'U') IS NOT NULL DROP TABLE dbo.m202506;
CREATE TABLE dbo.m202506 (
    run_date NVARCHAR(255) NULL,
    reporting_period NVARCHAR(255) NULL,
    reporting_airport NVARCHAR(255) NULL,
    origin_destination_country NVARCHAR(255) NULL,
    origin_destination NVARCHAR(255) NULL,
    airline_name NVARCHAR(255) NULL,
    arrival_departure NVARCHAR(255) NULL,
    scheduled_charter NVARCHAR(255) NULL,
    number_flights_matched NVARCHAR(255) NULL,
    actual_flights_unmatched NVARCHAR(255) NULL,
    number_flights_cancelled NVARCHAR(255) NULL,
    flights_more_than_15_minutes_early_percent NVARCHAR(255) NULL,
    flights_15_minutes_early_to_1_minute_early_percent NVARCHAR(255) NULL,
    flights_0_to_15_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_16_and_30_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_31_and_60_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_61_and_120_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_121_and_180_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_181_and_360_minutes_late_percent NVARCHAR(255) NULL,
    flights_more_than_360_minutes_late_percent NVARCHAR(255) NULL,
    flights_unmatched_percent NVARCHAR(255) NULL,
    flights_cancelled_percent NVARCHAR(255) NULL,
    average_delay_mins NVARCHAR(255) NULL,
    previous_year_month_flights_matched NVARCHAR(255) NULL,
    previous_year_month_early_to_15_mins_late_percent NVARCHAR(255) NULL,
    previous_year_month_average_delay NVARCHAR(255) NULL
);
BULK INSERT dbo.m202506
FROM 'C:\HeathrowData\202506-full-analysis-arrival-departure.csv'
WITH (FIRSTROW = 2, LASTROW = 7235, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0d0a', TABLOCK);

IF OBJECT_ID('dbo.m202507', 'U') IS NOT NULL DROP TABLE dbo.m202507;
CREATE TABLE dbo.m202507 (
    run_date NVARCHAR(255) NULL,
    reporting_period NVARCHAR(255) NULL,
    reporting_airport NVARCHAR(255) NULL,
    origin_destination_country NVARCHAR(255) NULL,
    origin_destination NVARCHAR(255) NULL,
    airline_name NVARCHAR(255) NULL,
    arrival_departure NVARCHAR(255) NULL,
    scheduled_charter NVARCHAR(255) NULL,
    number_flights_matched NVARCHAR(255) NULL,
    actual_flights_unmatched NVARCHAR(255) NULL,
    number_flights_cancelled NVARCHAR(255) NULL,
    flights_more_than_15_minutes_early_percent NVARCHAR(255) NULL,
    flights_15_minutes_early_to_1_minute_early_percent NVARCHAR(255) NULL,
    flights_0_to_15_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_16_and_30_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_31_and_60_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_61_and_120_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_121_and_180_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_181_and_360_minutes_late_percent NVARCHAR(255) NULL,
    flights_more_than_360_minutes_late_percent NVARCHAR(255) NULL,
    flights_unmatched_percent NVARCHAR(255) NULL,
    flights_cancelled_percent NVARCHAR(255) NULL,
    average_delay_mins NVARCHAR(255) NULL,
    previous_year_month_flights_matched NVARCHAR(255) NULL,
    previous_year_month_early_to_15_mins_late_percent NVARCHAR(255) NULL,
    previous_year_month_average_delay NVARCHAR(255) NULL
);
BULK INSERT dbo.m202507
FROM 'C:\HeathrowData\202507-full-analysis-arrival-departure.csv'
WITH (FIRSTROW = 2, LASTROW = 7155, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0d0a', TABLOCK);

IF OBJECT_ID('dbo.m202508', 'U') IS NOT NULL DROP TABLE dbo.m202508;
CREATE TABLE dbo.m202508 (
    run_date NVARCHAR(255) NULL,
    reporting_period NVARCHAR(255) NULL,
    reporting_airport NVARCHAR(255) NULL,
    origin_destination_country NVARCHAR(255) NULL,
    origin_destination NVARCHAR(255) NULL,
    airline_name NVARCHAR(255) NULL,
    arrival_departure NVARCHAR(255) NULL,
    scheduled_charter NVARCHAR(255) NULL,
    number_flights_matched NVARCHAR(255) NULL,
    actual_flights_unmatched NVARCHAR(255) NULL,
    number_flights_cancelled NVARCHAR(255) NULL,
    flights_more_than_15_minutes_early_percent NVARCHAR(255) NULL,
    flights_15_minutes_early_to_1_minute_early_percent NVARCHAR(255) NULL,
    flights_0_to_15_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_16_and_30_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_31_and_60_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_61_and_120_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_121_and_180_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_181_and_360_minutes_late_percent NVARCHAR(255) NULL,
    flights_more_than_360_minutes_late_percent NVARCHAR(255) NULL,
    flights_unmatched_percent NVARCHAR(255) NULL,
    flights_cancelled_percent NVARCHAR(255) NULL,
    average_delay_mins NVARCHAR(255) NULL,
    previous_year_month_flights_matched NVARCHAR(255) NULL,
    previous_year_month_early_to_15_mins_late_percent NVARCHAR(255) NULL,
    previous_year_month_average_delay NVARCHAR(255) NULL
);
BULK INSERT dbo.m202508
FROM 'C:\HeathrowData\202508-full-analysis-arrival-departure.csv'
WITH (FIRSTROW = 2, LASTROW = 7066, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0d0a', TABLOCK);

IF OBJECT_ID('dbo.m202509', 'U') IS NOT NULL DROP TABLE dbo.m202509;
CREATE TABLE dbo.m202509 (
    run_date NVARCHAR(255) NULL,
    reporting_period NVARCHAR(255) NULL,
    reporting_airport NVARCHAR(255) NULL,
    origin_destination_country NVARCHAR(255) NULL,
    origin_destination NVARCHAR(255) NULL,
    airline_name NVARCHAR(255) NULL,
    arrival_departure NVARCHAR(255) NULL,
    scheduled_charter NVARCHAR(255) NULL,
    number_flights_matched NVARCHAR(255) NULL,
    actual_flights_unmatched NVARCHAR(255) NULL,
    number_flights_cancelled NVARCHAR(255) NULL,
    flights_more_than_15_minutes_early_percent NVARCHAR(255) NULL,
    flights_15_minutes_early_to_1_minute_early_percent NVARCHAR(255) NULL,
    flights_0_to_15_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_16_and_30_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_31_and_60_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_61_and_120_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_121_and_180_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_181_and_360_minutes_late_percent NVARCHAR(255) NULL,
    flights_more_than_360_minutes_late_percent NVARCHAR(255) NULL,
    flights_unmatched_percent NVARCHAR(255) NULL,
    flights_cancelled_percent NVARCHAR(255) NULL,
    average_delay_mins NVARCHAR(255) NULL,
    previous_year_month_flights_matched NVARCHAR(255) NULL,
    previous_year_month_early_to_15_mins_late_percent NVARCHAR(255) NULL,
    previous_year_month_average_delay NVARCHAR(255) NULL
);
BULK INSERT dbo.m202509
FROM 'C:\HeathrowData\202509-full-analysis-arrival-departure.csv'
WITH (FIRSTROW = 2, LASTROW = 7150, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0d0a', TABLOCK);

IF OBJECT_ID('dbo.m202510', 'U') IS NOT NULL DROP TABLE dbo.m202510;
CREATE TABLE dbo.m202510 (
    run_date NVARCHAR(255) NULL,
    reporting_period NVARCHAR(255) NULL,
    reporting_airport NVARCHAR(255) NULL,
    origin_destination_country NVARCHAR(255) NULL,
    origin_destination NVARCHAR(255) NULL,
    airline_name NVARCHAR(255) NULL,
    arrival_departure NVARCHAR(255) NULL,
    scheduled_charter NVARCHAR(255) NULL,
    number_flights_matched NVARCHAR(255) NULL,
    actual_flights_unmatched NVARCHAR(255) NULL,
    number_flights_cancelled NVARCHAR(255) NULL,
    flights_more_than_15_minutes_early_percent NVARCHAR(255) NULL,
    flights_15_minutes_early_to_1_minute_early_percent NVARCHAR(255) NULL,
    flights_0_to_15_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_16_and_30_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_31_and_60_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_61_and_120_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_121_and_180_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_181_and_360_minutes_late_percent NVARCHAR(255) NULL,
    flights_more_than_360_minutes_late_percent NVARCHAR(255) NULL,
    flights_unmatched_percent NVARCHAR(255) NULL,
    flights_cancelled_percent NVARCHAR(255) NULL,
    average_delay_mins NVARCHAR(255) NULL,
    previous_year_month_flights_matched NVARCHAR(255) NULL,
    previous_year_month_early_to_15_mins_late_percent NVARCHAR(255) NULL,
    previous_year_month_average_delay NVARCHAR(255) NULL
);
BULK INSERT dbo.m202510
FROM 'C:\HeathrowData\202510-full-analysis-arrival-departure.csv'
WITH (FIRSTROW = 2, LASTROW = 7184, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0d0a', TABLOCK);

IF OBJECT_ID('dbo.m202511', 'U') IS NOT NULL DROP TABLE dbo.m202511;
CREATE TABLE dbo.m202511 (
    run_date NVARCHAR(255) NULL,
    reporting_period NVARCHAR(255) NULL,
    reporting_airport NVARCHAR(255) NULL,
    origin_destination_country NVARCHAR(255) NULL,
    origin_destination NVARCHAR(255) NULL,
    airline_name NVARCHAR(255) NULL,
    arrival_departure NVARCHAR(255) NULL,
    scheduled_charter NVARCHAR(255) NULL,
    number_flights_matched NVARCHAR(255) NULL,
    actual_flights_unmatched NVARCHAR(255) NULL,
    number_flights_cancelled NVARCHAR(255) NULL,
    flights_more_than_15_minutes_early_percent NVARCHAR(255) NULL,
    flights_15_minutes_early_to_1_minute_early_percent NVARCHAR(255) NULL,
    flights_0_to_15_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_16_and_30_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_31_and_60_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_61_and_120_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_121_and_180_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_181_and_360_minutes_late_percent NVARCHAR(255) NULL,
    flights_more_than_360_minutes_late_percent NVARCHAR(255) NULL,
    flights_unmatched_percent NVARCHAR(255) NULL,
    flights_cancelled_percent NVARCHAR(255) NULL,
    average_delay_mins NVARCHAR(255) NULL,
    previous_year_month_flights_matched NVARCHAR(255) NULL,
    previous_year_month_early_to_15_mins_late_percent NVARCHAR(255) NULL,
    previous_year_month_average_delay NVARCHAR(255) NULL
);
BULK INSERT dbo.m202511
FROM 'C:\HeathrowData\202511-full-analysis-arrival-departure.csv'
WITH (FIRSTROW = 2, LASTROW = 6014, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0d0a', TABLOCK);

IF OBJECT_ID('dbo.m202512', 'U') IS NOT NULL DROP TABLE dbo.m202512;
CREATE TABLE dbo.m202512 (
    run_date NVARCHAR(255) NULL,
    reporting_period NVARCHAR(255) NULL,
    reporting_airport NVARCHAR(255) NULL,
    origin_destination_country NVARCHAR(255) NULL,
    origin_destination NVARCHAR(255) NULL,
    airline_name NVARCHAR(255) NULL,
    arrival_departure NVARCHAR(255) NULL,
    scheduled_charter NVARCHAR(255) NULL,
    number_flights_matched NVARCHAR(255) NULL,
    actual_flights_unmatched NVARCHAR(255) NULL,
    number_flights_cancelled NVARCHAR(255) NULL,
    flights_more_than_15_minutes_early_percent NVARCHAR(255) NULL,
    flights_15_minutes_early_to_1_minute_early_percent NVARCHAR(255) NULL,
    flights_0_to_15_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_16_and_30_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_31_and_60_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_61_and_120_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_121_and_180_minutes_late_percent NVARCHAR(255) NULL,
    flights_between_181_and_360_minutes_late_percent NVARCHAR(255) NULL,
    flights_more_than_360_minutes_late_percent NVARCHAR(255) NULL,
    flights_unmatched_percent NVARCHAR(255) NULL,
    flights_cancelled_percent NVARCHAR(255) NULL,
    average_delay_mins NVARCHAR(255) NULL,
    previous_year_month_flights_matched NVARCHAR(255) NULL,
    previous_year_month_early_to_15_mins_late_percent NVARCHAR(255) NULL,
    previous_year_month_average_delay NVARCHAR(255) NULL
);
BULK INSERT dbo.m202512
FROM 'C:\HeathrowData\202512-full-analysis-arrival-departure.csv'
WITH (FIRSTROW = 2, LASTROW = 5716, FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0d0a', TABLOCK);

/* ---- Combine all 12 months into one table ---- */
IF OBJECT_ID('dbo.punctuality_monthly', 'U') IS NOT NULL DROP TABLE dbo.punctuality_monthly;
SELECT *
INTO dbo.punctuality_monthly
FROM (
SELECT '202501' AS source_month, * FROM dbo.m202501
UNION ALL
SELECT '202502' AS source_month, * FROM dbo.m202502
UNION ALL
SELECT '202503' AS source_month, * FROM dbo.m202503
UNION ALL
SELECT '202504' AS source_month, * FROM dbo.m202504
UNION ALL
SELECT '202505' AS source_month, * FROM dbo.m202505
UNION ALL
SELECT '202506' AS source_month, * FROM dbo.m202506
UNION ALL
SELECT '202507' AS source_month, * FROM dbo.m202507
UNION ALL
SELECT '202508' AS source_month, * FROM dbo.m202508
UNION ALL
SELECT '202509' AS source_month, * FROM dbo.m202509
UNION ALL
SELECT '202510' AS source_month, * FROM dbo.m202510
UNION ALL
SELECT '202511' AS source_month, * FROM dbo.m202511
UNION ALL
SELECT '202512' AS source_month, * FROM dbo.m202512
) AS all_months;
GO

/* ---- CHECK: rows per month (total, and Heathrow only) ---- */
SELECT source_month,
       COUNT(*) AS total_rows,
       SUM(CASE WHEN reporting_airport = 'HEATHROW' THEN 1 ELSE 0 END) AS heathrow_rows
FROM dbo.punctuality_monthly
GROUP BY source_month
ORDER BY source_month;
