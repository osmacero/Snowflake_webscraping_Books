# Architecture

## Snowflake Web Scraping Books

This document describes the architecture of the **Snowflake Web Scraping Books** project.

## Objective

The project demonstrates a simple external-data pipeline:

**Web page → Python scraping → CSV → Snowflake → SQL transformation → Analytics**

## High-Level Flow

```mermaid
flowchart TD
    A[Books to Scrape] --> B[HTTP Request]
    B --> C[BeautifulSoup HTML Parsing]
    C --> D[Python Data Extraction]
    D --> E[pandas DataFrame]
    E --> F[books_scraped.csv]
    F --> G[Snowflake BRONZE.BOOKS_RAW]
    G --> H[SQL Cleaning and Type Conversion]
    H --> I[Snowflake SILVER.BOOKS]
    I --> J[Aggregations and KPIs]
    J --> K[Snowflake GOLD.BOOK_RATING_ANALYTICS]
    K --> L[Analytics]
```

## Extraction Layer

The extraction layer runs locally in Python using:
- `requests`
- `BeautifulSoup`
- `pandas`

The script extracts:
- `TITLE`
- `PRICE_RAW`
- `RATING`
- `AVAILABILITY`
- `PRODUCT_URL`

The first page produced **20 rows × 5 columns** and generated `books_scraped.csv`.

## Bronze Layer

Object:

`WEB_SCRAPING_DB.BRONZE.BOOKS_RAW`

Purpose:
- preserve extracted source values
- avoid premature transformation
- retain raw data for traceability

The price field arrived with encoding characters such as:

`Â£51.77`

This value was intentionally preserved in Bronze.

## Silver Layer

Object:

`WEB_SCRAPING_DB.SILVER.BOOKS`

Purpose:
- clean raw values
- standardize data types
- prepare data for analysis

Price transformation:

```sql
TRY_TO_DECIMAL(
    REGEXP_REPLACE(PRICE_RAW, '[^0-9.]', ''),
    10,
    2
) AS PRICE_GBP
```

Conceptually:

```text
PRICE_RAW = Â£51.77
        ↓
REGEXP_REPLACE
        ↓
51.77
        ↓
TRY_TO_DECIMAL
        ↓
PRICE_GBP = 51.77
```

## Gold Layer

Object:

`WEB_SCRAPING_DB.GOLD.BOOK_RATING_ANALYTICS`

Purpose:
Create analytical metrics by rating.

Measures:
- `BOOK_COUNT`
- `AVG_PRICE_GBP`
- `MIN_PRICE_GBP`
- `MAX_PRICE_GBP`

Additional queries calculate:
- total books
- average price
- minimum price
- maximum price
- average rating
- most expensive book
- least expensive book

## End-to-End Flow

```text
Books to Scrape
      ↓
requests
      ↓
BeautifulSoup
      ↓
Python
      ↓
pandas DataFrame
      ↓
books_scraped.csv
      ↓
BRONZE.BOOKS_RAW
      ↓
SQL cleaning
      ↓
SILVER.BOOKS
      ↓
SQL aggregations
      ↓
GOLD.BOOK_RATING_ANALYTICS
      ↓
Analytics
```

## Scope

This repository is a small hands-on MVP and portfolio project. It demonstrates the complete flow rather than large-scale production web scraping.
