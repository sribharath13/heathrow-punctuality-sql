-- ============================================
-- Heathrow Project 1 — Stage 4: JOIN Analysis (2026-12-26)
-- Sri's own queries, run in SSMS on real CAA 2025 data
-- punctuality_clean (delay data) JOIN airlines_lookup
-- (home_country, alliance) ON airline_name — SQL's VLOOKUP.
-- Lookup table build script: 05-airlines-lookup.sql in this repo.
-- ============================================

-- JOIN 1: Worst Heathrow airlines, now with country + alliance
SELECT TOP 20
    p.airline_name,
    l.home_country,
    l.alliance,
    SUM(p.flights_matched) AS flights,
    SUM(p.flights_matched * p.avg_delay_mins)
      / NULLIF(SUM(p.flights_matched), 0) AS weighted_delay
FROM punctuality_clean p
INNER JOIN airlines_lookup l
    ON p.airline_name = l.airline_name
WHERE p.reporting_airport = 'HEATHROW'
  AND p.avg_delay_mins IS NOT NULL
GROUP BY p.airline_name, l.home_country, l.alliance
HAVING SUM(p.flights_matched) >= 1000
ORDER BY weighted_delay DESC;
-- Top: AIR INDIA (India, Star Alliance) 32.04 — matches Stage 1.

-- JOIN 2: Which alliance performs best at Heathrow?
SELECT l.alliance,
       COUNT(DISTINCT p.airline_name) AS airlines,
       SUM(p.flights_matched) AS flights,
       SUM(p.flights_matched * p.avg_delay_mins)
         / NULLIF(SUM(p.flights_matched), 0) AS weighted_delay
FROM punctuality_clean p
INNER JOIN airlines_lookup l
    ON p.airline_name = l.airline_name
WHERE p.reporting_airport = 'HEATHROW'
  AND p.avg_delay_mins IS NOT NULL
GROUP BY l.alliance
ORDER BY weighted_delay;
-- SkyTeam       15 airlines   59,130 flights   11.52  <- BEST
-- Oneworld      13 airlines  295,503 flights   12.56
-- Non-alliance  31 airlines   41,452 flights   13.07
-- Star Alliance 23 airlines   79,497 flights   14.70  <- WORST
-- Total flights 475,582 = Heathrow full year (cross-check passed)
-- Note: SkyTeam shows 15 not 16 — TAROM has 0 Heathrow flights
-- and NULL delay, so the NOT NULL filter removes it.

-- JOIN 3: LEFT JOIN data-quality check — any airline in the
-- punctuality data missing from the lookup?
SELECT p.airline_name,
       SUM(p.flights_matched) AS flights
FROM punctuality_clean p
LEFT JOIN airlines_lookup l
    ON p.airline_name = l.airline_name
WHERE p.reporting_airport = 'HEATHROW'
  AND l.airline_name IS NULL
GROUP BY p.airline_name;
-- Result: 0 rows — all 94 Heathrow airlines matched. Lookup complete.
