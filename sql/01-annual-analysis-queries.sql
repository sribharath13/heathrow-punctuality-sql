-- ============================================
-- Heathrow Project 1 — Day 1 Queries (2026-12-25)
-- Sri's own queries, run in SSMS on real CAA 2025 data
-- Database: Heathrow flights database
-- Table: punctuality (staging — all columns NVARCHAR(255))
-- ============================================

-- STEP 4: Count check (import verification)
SELECT COUNT(*) AS total_rows FROM punctuality;
-- Result: 13,217 ✔

SELECT COUNT(*) AS heathrow_rows FROM punctuality
WHERE reporting_airport = 'HEATHROW';
-- Result: 911 ✔

-- STEP 5: First analysis — Heathrow airline-wise average delay
SELECT airline_name,
       AVG(CAST(average_delay_mins AS FLOAT)) AS avg_delay
FROM punctuality
WHERE reporting_airport = 'HEATHROW'
GROUP BY airline_name
ORDER BY avg_delay DESC;
-- Top: RWANDAIR 130.75 — but only 4 routes (small sample!)

-- STEP 6: Add routes count — is the average trustworthy?
SELECT airline_name,
       COUNT(*) AS routes_count,
       AVG(CAST(average_delay_mins AS FLOAT)) AS avg_delay
FROM punctuality
WHERE reporting_airport = 'HEATHROW'
GROUP BY airline_name
ORDER BY avg_delay DESC;
-- RWANDAIR: 4 routes | BRITISH AIRWAYS PLC: 375 routes, 14.81 mins

-- STEP 7: HAVING — only airlines with 10+ routes (trustworthy list)
SELECT airline_name,
       COUNT(*) AS routes_count,
       AVG(CAST(average_delay_mins AS FLOAT)) AS avg_delay
FROM punctuality
WHERE reporting_airport = 'HEATHROW'
GROUP BY airline_name
HAVING COUNT(*) >= 10
ORDER BY avg_delay DESC;
-- FINDING: Among major airlines at Heathrow, AMERICAN AIRLINES
-- has the highest average delay: 30.75 mins (35 routes).
-- British Airways (largest, 375 routes): 14.81 mins.
-- Note: TITAN AIRWAYS LTD avg_delay = NULL (no delay data — cleaning issue).

-- STEP 8A: Dirt check — how many rows have no delay data?
SELECT COUNT(*) AS no_delay_data FROM punctuality
WHERE average_delay_mins IS NULL;
-- Result: 2,991 rows

-- STEP 8B: Clean table (proper types, NULLIF for empties)
-- (full query run in SSMS; saved by Sri as 02-create-clean-table.sql)
-- Table created: punctuality_clean — 13,217 rows ✔

-- STEP 9: WEIGHTED delay — every FLIGHT equal weight (the true ranking)
SELECT airline_name,
       SUM(flights_matched) AS total_flights,
       SUM(flights_matched * avg_delay_mins) / SUM(flights_matched) AS weighted_delay
FROM punctuality_clean
WHERE reporting_airport = 'HEATHROW' AND avg_delay_mins IS NOT NULL
GROUP BY airline_name
HAVING SUM(flights_matched) >= 1000
ORDER BY weighted_delay DESC;
-- FINDINGS: AIR INDIA 32.04 (4,606 flights) worst weighted;
-- QANTAS 27.72; AMERICAN 22.56.
-- BRITISH AIRWAYS: 240,782 flights, weighted 11.97
-- (simple AVG said 14.81 — method changes the answer!)
-- MALAYSIAN: simple 89.25 → weighted 13.22 (small-route distortion).

-- STEP 10: Arrivals vs Departures (Heathrow, weighted)
SELECT arrival_departure,
       SUM(flights_matched) AS total_flights,
       SUM(flights_matched * avg_delay_mins) / SUM(flights_matched) AS weighted_delay
FROM punctuality_clean
WHERE reporting_airport = 'HEATHROW' AND avg_delay_mins IS NOT NULL
GROUP BY arrival_departure;
-- FINDING: Arrivals 12.98 mins vs Departures 12.68 mins —
-- nearly equal; arrivals slightly worse (delays carried in
-- from origin airports). Flights balanced: A 237,710 / D 237,872.

-- STEP 11: Cancellations — COUNT vs RATE (NULLIF fixes divide-by-zero)
SELECT airline_name,
       SUM(flights_matched) AS total_flights,
       SUM(flights_cancelled) AS total_cancelled,
       SUM(flights_cancelled) * 100.0 / NULLIF(SUM(flights_matched) + SUM(flights_cancelled), 0) AS cancel_rate_pct
FROM punctuality_clean
WHERE reporting_airport = 'HEATHROW'
GROUP BY airline_name
ORDER BY total_cancelled DESC;
-- FINDINGS: BA most cancellations (3,078) but rate only 1.26%.
-- FINNAIR rate highest among operating airlines: 6.63% (272).
-- AMERICAN 2.79%. QATAR 0.39% / EMIRATES 0.33% lowest.
-- Data quirk: LAN CHILE & IRAN AIR show 100% (0 matched, few cancelled).
-- 0/0 airlines (LATAM, TITAN...) return NULL thanks to NULLIF.
-- Lesson: count topper is not rate topper; * 100.0 avoids integer division.

-- STEP 12: Worst routes (weighted, 500+ flights)
-- FINDING: KIGALI 55.00 mins (708 flights) worst; PERTH 27.00;
-- PHOENIX 25.20; DELHI 24.62. Best: BEIJING DAXING 4.00.
-- Kigali = RwandAir's route — airline story and route story match.

-- STEP 13: CASE WHEN + CTE — airline ratings (Good/Average/Poor)
-- Poor: AIR INDIA, QANTAS, AMERICAN, AIR PORTUGAL.
-- Average: BRITISH AIRWAYS (11.97). (Full query = Step 16 view.)

-- STEP 14: All UK airports weighted ranking (no Heathrow filter)
-- FINDING: MANCHESTER worst 19.81; HEATHROW rank 18 of 25,
-- 12.83 mins, 475,582 flights (biggest airport, below-average delay).

-- STEP 15: RANK() OVER (ORDER BY weighted_delay DESC) on CTE
-- SQL confirmed: MANCHESTER rank 1, HEATHROW rank 18.

-- STEP 16: VIEW created — vw_heathrow_airline_ratings
-- (Step 13 query saved as a view; Stage 2 dashboard will connect to it.)

-- ============================================
-- STAGE 1 COMPLETE (Steps 1-16) — 2026-12-25
-- NEXT: Stage 2 — Power BI live connection + dashboard.
-- Stage 3 monthly trend, Stage 4 JOIN, Stage 5 portfolio/GitHub.
-- ============================================
