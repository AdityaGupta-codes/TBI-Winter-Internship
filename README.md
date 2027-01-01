# AI-Enabled Business Intelligence Internship (TBI-GEU)

Weekly work from my 9-week internship.

## Project

**Question:** Which districts in India may need more UPI merchants?

**Data:** [PhonePe Pulse](https://github.com/PhonePe/pulse) (CDLA-Permissive-2.0)

PhonePe Pulse has no merchant counts, so this project uses proxies: transactions per registered user (district level) and Retail share of transactions (state level). It covers PhonePe only, not all of UPI.

## Week 1: Problem and dataset

Chose the problem (where more UPI merchants are needed, made specific to PhonePe) and the dataset (PhonePe Pulse) for the 9-week analysis.

## Week 2: SQL and Python EDA

| File | What it contains |
|---|---|
| `W2_queries.sql` | 10 practice queries and the SQL Murder Mystery solution |
| `notebook_TBI-26200085.ipynb` | Data download, cleaning and exploratory analysis |

## How to run

1. Open `notebook_TBI-26200085.ipynb` in Google Colab and choose **Run all**. It downloads the data and creates the CSV files and `upi.db`.
2. Download `upi.db` and open it in DB Browser for SQLite.
3. Run queries 1 to 10 from `W2_queries.sql`.
4. Run the Murder Mystery queries on the database from [Knight Lab](https://mystery.knightlab.com).

## Tools

SQL (SQLite), Python, pandas, matplotlib, seaborn
