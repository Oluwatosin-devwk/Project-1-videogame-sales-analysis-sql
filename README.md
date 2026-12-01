# Project-1-videogame-sales-analysis-sql

## Objective
Analyse historical video game sales to find which games, genres, platforms, publishers and regions drive the most revenue, and when sales peaked.

## Dataset
- Source: Kaggle, *Video Game Sales* (`vgsales.csv`)
- 16,598 games, with platform, release year, genre, publisher and sales by region
- All sales figures are in millions of units

## Tools
MySQL 8.0, MySQL Workbench

## Data Cleaning
| Check | Result |
|---|---|
| Total rows | 16,598 |
| Missing `year` (stored as text `N/A`) | 271 |
| Missing `publisher` (stored as text `N/A`) | 58 |
| Duplicate name and platform pairs | 5 (inspected and kept) |

**Decisions**
- Rows with `N/A` were kept in genre, platform and regional totals.
- Rows with `N/A` years were excluded from the yearly trend (`where year <> 'N/A'`).
- `N/A` is not a real publisher, so it should be excluded from any publisher ranking.

## Questions Answered
1. How many rows are there, and how many values are missing?
2. Are there duplicate games?
3. Which platforms have the most missing years?
4. What are the top 10 best-selling games?
5. Which genres sell the most?
6. Which platforms sell the most?
7. Who are the top 5 publishers?
8. How do sales change by year?
9. Which region buys the most?

## Key Findings
- **Top game:** Wii Sports (Wii, 2006) with 82.74M, almost double Super Mario Bros. in second place (40.24M).
- **Top genres:** Action (1,751.18M), Sports (1,330.93M) and Shooter (1,037.35M).
- **Top platform:** PS2 with 1,255.64M from 2,161 games. DS has a similar number of games (2,163) but only 822.49M in sales.
- **Top publisher:** Nintendo with 1,786.54M from 702 games, about 2.5M per game. Electronic Arts is second with 1,110.32M from 1,351 games, about 0.8M per game.
- **Peak years:** 2008 (678.90M), 2009 (667.30M) and 2007 (611.13M).
- **Regions:** North America 4,392.95M (about 49% of regional sales), Europe 2,434.13M, Japan 1,291.00M, Other 797.75M.

## Recommendations
1. Prioritise Action, Sports and Shooter titles, which together account for about 4,119M in sales.
2. Launch in North America first, since it is about half of all sales.
3. Study Nintendo's model. Strong franchises outperform sheer volume of releases.
4. Treat 2007 to 2009 as the benchmark peak, driven by the Wii, DS, PS3 and Xbox 360 era.
5. Improve data collection. Missing years and publishers limit the analysis.

## SQL Skills Demonstrated
`SELECT`, `WHERE`, `GROUP BY`, `HAVING`, `ORDER BY`, `LIMIT`, `SUM`, `COUNT`, `ROUND`, aliases, subqueries, data cleaning and validation

## Files
- `vgsales_analysis.sql`: all queries, commented by question
- `vgsales.csv`: dataset
- `screenshots/`: query outputs

## Author
Oluwatosin Ewetuga | linkedin.com/in/oluwatosinewetuga
