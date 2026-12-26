# Heathrow Flight Punctuality 2025 — SQL & Power BI Analysis

> My first data engineering project: I took the UK Civil Aviation Authority's real 2025
> flight punctuality data, loaded it into SQL Server, cleaned and analysed it with SQL,
> and built a live-connected Power BI dashboard on top.

![Overview dashboard](images/01-overview.png)

## Headline findings (Heathrow, 2025)

- **475,582 flights**, flight-weighted average delay **12.83 minutes**, 6,376 cancellations (**1.32%**)
- **Worst route: Kigali — 55.0 min** average delay (≥500 flights). Best major route: Beijing Daxing, 4.0 min
- **Worst airline (≥1,000 flights): Air India — 32.04 min**. British Airways, Heathrow's biggest
  carrier (240,782 flights), averaged 11.97 min
- **July was the worst month (18.52 min)**; February the best (8.43 min) — summer congestion is real
- **March 2025 cancellations spiked to 1,840 (4.61%)** vs 0.6–1.7% in every other month —
  the month Heathrow closed for a day because of the substation fire. The data tells the story
- **Alliances:** SkyTeam best (11.52 min) · Star Alliance worst (14.70 min), dragged down by Air India
- Heathrow ranks **18th of 25 UK airports** for delay; Manchester is worst (19.81 min)

## What I built

| Stage | What | Skills |
|---|---|---|
| 1 | Annual CAA file imported and analysed | SSMS import, staging tables, `GROUP BY`/`HAVING`, flight-weighted averages, `CASE WHEN` + CTE ratings, `RANK()`, views |
| 2 | Power BI dashboard (5 pages) | Import mode connected to SQL Server, DAX measures, page/visual filters, refresh |
| 3 | 12 monthly files → monthly trend | `BULK INSERT` scripting, `UNION ALL`, clean typed tables (`CAST`/`NULLIF`), `TRY_CAST` debugging |
| 4 | Airline lookup + JOIN analysis | Lookup/dimension table design, `PRIMARY KEY`, `INNER JOIN`, `LEFT JOIN` data-quality checks, `COUNT(DISTINCT)` |

## Dashboard

| Page | Screenshot |
|---|---|
| Overview — KPIs, monthly curve, slowest majors | [01-overview.png](images/01-overview.png) |
| Airlines & routes — Kigali worst route | [02-airlines-routes.png](images/02-airlines-routes.png) |
| Monthly trend — July peak, March fire callout | [03-monthly-trend.png](images/03-monthly-trend.png) |
| Alliances — SkyTeam vs Star Alliance | [04-alliances.png](images/04-alliances.png) |
| UK airport ranking + decomposition tree | [05-airport-ranking.png](images/05-airport-ranking.png) |

The dashboard connects to my local SQL Server (`(local)\TEW_SQLEXPRESS`) — pressing **Refresh**
re-pulls the data. All delay figures are **flight-weighted** (a route with 4 flights never
outweighs one with 40,000).

## SQL files

- `sql/01-annual-analysis-queries.sql` — Stage 1: counts, weighted delay, cancellations, worst routes, ratings CTE, airport ranking, view
- `sql/03-monthly-bulk-import.sql` — Stage 3: loads all 12 monthly CSVs (`BULK INSERT`) and stacks them with `UNION ALL`
- `sql/04-monthly-trend-queries.sql` — Stage 3: data-quality fixes, clean-table build, delay & cancellation trends
- `sql/05-airlines-lookup.sql` — Stage 4: builds the 94-airline lookup table (country, alliance)
- `sql/06-join-queries.sql` — Stage 4: JOIN analysis — alliance league table + LEFT JOIN completeness check

## Data quality problems I found and fixed (the real learning)

1. **Comma inside a name** — `"WESTERN AIR CHARTER, INC, DBA JET EDGE"` broke `BULK INSERT`
   (it doesn't honour CSV quotes), shifting that row's values one column across so a `'D'`
   landed in a numeric column. Found by scanning with `TRY_CAST`; the 2 corrupt rows were removed.
2. **Loader quirk** — two cells stored as `'0.000000'` in an INT column; fixed at source and reloaded.
3. **Small-sample trap** — RwandAir "averaged" 130 min delay… on 4 routes. Every ranking in this
   project uses minimum-flight thresholds and flight-weighted averages.
4. **Verify, don't trust** — a "(rows affected)" message is not proof. Every step was verified
   with `COUNT(*)` checks (13,217 annual rows; 77,837 monthly rows; 475,582 Heathrow flights).

## Data source

UK Civil Aviation Authority — flight punctuality statistics 2025 (annual + monthly files):
https://www.caa.co.uk/data-and-analysis/uk-aviation-market/flight-punctuality/
Raw CSVs are not redistributed here; download them from the CAA and run the scripts in order.

## Tools

SQL Server Express · SSMS · Power BI Desktop · T-SQL

---
*Part of a self-directed data engineering portfolio (Project 1 of 5 — Heathrow series).*
