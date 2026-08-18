# Snowflake Web Scraping Books

Hands-on data engineering project that extracts book data from a public web page with Python and loads it into Snowflake for transformation and analytics.

## Project Overview

This project demonstrates an end-to-end flow:

**Books to Scrape → Python → CSV → Snowflake Bronze → Silver → Gold → Analytics**

The objective was to practice:
- Web scraping with Python
- HTML parsing with BeautifulSoup
- DataFrame creation with pandas
- CSV ingestion into Snowflake
- Bronze / Silver / Gold transformations
- SQL-based data cleaning
- Analytical queries in Snowflake

## Source

The data was extracted from **Books to Scrape**, using the first page as an MVP.

Extracted fields:
- `TITLE`
- `PRICE_RAW`
- `RATING`
- `AVAILABILITY`
- `PRODUCT_URL`

The MVP produced **20 books and 5 fields**.

## Repository Structure

```text
snowflake-webscraping-books/
│
├── README.md
├── .gitignore
├── .gitattributes
│
├── Python/
│   └── 01_scrape_books.py
├── Data/
│   └── books_scraped.csv
├── SQL/
│   ├── 02_create_bronze.sql
│   ├── 03_bronze_silver.sql
│   └── 04_gold_analytics.sql
├── Screenshots/
│   ├── 00_VSCode_Scraping_Python.png
│   ├── 01_Silver_Books.png
│   ├── 02_analitica_por_rating.png
│   ├── 03_KPI_generales.png
│   ├── 04_Libro_mas_caro.png
│   └── 05_libro_mas_barato.png
└── Docs/
    └── architecture.md
```

## Architecture

```mermaid
flowchart LR
    A[Books to Scrape] --> B[Python requests]
    B --> C[BeautifulSoup]
    C --> D[pandas DataFrame]
    D --> E[books_scraped.csv]
    E --> F[Snowflake BRONZE.BOOKS_RAW]
    F --> G[SQL Cleaning]
    G --> H[Snowflake SILVER.BOOKS]
    H --> I[Aggregations / KPIs]
    I --> J[Snowflake GOLD.BOOK_RATING_ANALYTICS]
```

See [`Docs/architecture.md`](Docs/architecture.md) for the detailed architecture.

## Bronze Layer

Raw scraped data was loaded into:

`WEB_SCRAPING_DB.BRONZE.BOOKS_RAW`

The Bronze layer preserves the original scraped values.

A data-quality issue appeared in the price field. Values arrived with encoding characters such as:

`Â£51.77`

The raw value was intentionally preserved in Bronze.

## Silver Layer

The Silver layer cleans and standardizes the raw data.

Target table:

`WEB_SCRAPING_DB.SILVER.BOOKS`

Price cleaning:

```sql
TRY_TO_DECIMAL(
    REGEXP_REPLACE(PRICE_RAW, '[^0-9.]', ''),
    10,
    2
)
```

This transforms values such as `Â£51.77` into `51.77`.

## Gold Layer

Gold table:

`WEB_SCRAPING_DB.GOLD.BOOK_RATING_ANALYTICS`

The Gold layer contains analytical aggregations by rating:
- number of books
- average price
- minimum price
- maximum price

## KPI Results

For the 20-book MVP:
- **Total books:** 20
- **Average price:** 38.05 GBP
- **Minimum price:** 13.99 GBP
- **Maximum price:** 57.25 GBP
- **Average rating:** 2.85

Most expensive book:
- **Our Band Could Be Your Life: Scenes from the American Indie Underground, 1981-1991**
- **57.25 GBP**
- Rating: **3**

Least expensive book:
- **Starving Hearts (Triangular Trade Trilogy, #1)**
- **13.99 GBP**
- Rating: **2**

## Technologies

- Python
- requests
- BeautifulSoup
- pandas
- CSV
- Snowflake
- SQL
- Bronze / Silver / Gold architecture

## Key Learning

The project demonstrates how external web data can be extracted with Python, preserved in a raw Bronze layer, cleaned and typed in Silver, and aggregated in Gold for analytics.

A key lesson was handling an encoding issue in the scraped price field. Instead of modifying the source value during extraction, the raw data was preserved and cleaned later in Snowflake.

## Portfolio Context

This repository is a hands-on learning and portfolio project created to demonstrate web scraping, Python-based data acquisition, Snowflake ingestion, SQL transformation, and analytical modeling.
