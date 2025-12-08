# Customer Conversion Funnel Analysis

## Objective
Analyze how users progress through the signup → verify → activate → purchase funnel and identify drop-off patterns.

## Tech Stack
- SQL (joins, window functions)
- Python (ETL → SQLite)
- Tableau (visual analysis)
- CSV datasets

## Key Questions
1. How many users complete each step?
2. What % drop-off occurs between steps?
3. Which channels convert the best?
4. How long does each step take?
5. Where should the company focus improvements?

## Files
- /data → datasets
- /sql → analysis queries
- /python → ETL script
- /tableau → dashboard guide
- README.md → documentation

## Insights
1. Majority drop-off occurs after signup.
2. Activation is the biggest predictor of purchase.
3. Google & Referral channels show highest conversions.
4. Long delays between verify → activate.
5. Funnel redesign can improve conversion by 20–30%.

## How to Run
1. Run ETL script:
   `python etl_load_data.py`
2. Open SQLite DB
3. Execute SQL scripts
4. Import CSVs into Tableau
5. Build dashboard using instructions
