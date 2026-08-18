-- ==========================================================
-- EJERCICIO 02 - CREATE BRONZE LAYER
-- Objetivo:
-- Crear la estructura inicial para almacenar los datos
-- obtenidos mediante web scraping.
-- ==========================================================

CREATE OR REPLACE DATABASE WEB_SCRAPING_DB;

CREATE OR REPLACE SCHEMA WEB_SCRAPING_DB.BRONZE;

CREATE OR REPLACE TABLE WEB_SCRAPING_DB.BRONZE.BOOKS_RAW (
    TITLE VARCHAR,
    PRICE_RAW VARCHAR,
    RATING INTEGER,
    AVAILABILITY VARCHAR,
    PRODUCT_URL VARCHAR
);

SELECT *
FROM WEB_SCRAPING_DB.BRONZE.BOOKS_RAW;