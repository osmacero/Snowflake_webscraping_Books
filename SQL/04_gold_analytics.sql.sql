-- ==========================================================
-- EJERCICIO 04 - GOLD ANALYTICS
-- Objetivo:
-- Crear métricas analíticas a partir de los datos limpios
-- almacenados en SILVER.BOOKS.
-- ==========================================================

-- 1. Crear esquema GOLD

CREATE SCHEMA IF NOT EXISTS WEB_SCRAPING_DB.GOLD;

-- ==========================================================
-- 2. Analítica por rating
-- ==========================================================
CREATE OR REPLACE TABLE WEB_SCRAPING_DB.GOLD.BOOK_RATING_ANALYTICS AS

SELECT
    RATING,
    COUNT(*)                    AS BOOK_COUNT,
    ROUND(AVG(PRICE_GBP), 2)    AS AVG_PRICE_GBP,
    MIN(PRICE_GBP)              AS MIN_PRICE_GBP,
    MAX(PRICE_GBP)              AS MAX_PRICE_GBP
FROM WEB_SCRAPING_DB.SILVER.BOOKS
GROUP BY RATING
ORDER BY RATING;

SELECT *
FROM WEB_SCRAPING_DB.GOLD.BOOK_RATING_ANALYTICS;

-- ==========================================================
-- 3. KPIs Generales
-- ==========================================================
SELECT
    COUNT(*)                         AS TOTAL_BOOKS,
    ROUND(AVG(PRICE_GBP), 2)         AS AVG_PRICE_GBP,
    MIN(PRICE_GBP)                   AS MIN_PRICE_GBP,
    MAX(PRICE_GBP)                   AS MAX_PRICE_GBP,
    ROUND(AVG(RATING), 2)            AS AVG_RATING
FROM WEB_SCRAPING_DB.SILVER.BOOKS;

-- ==========================================================
-- 4. Libro mas caro
-- ==========================================================
SELECT
    TITLE,
    PRICE_GBP,
    RATING
FROM WEB_SCRAPING_DB.SILVER.BOOKS
ORDER BY PRICE_GBP DESC
LIMIT 1;

-- ==========================================================
-- 5. Libro mas barato
-- ==========================================================
SELECT
    TITLE,
    PRICE_GBP,
    RATING
FROM WEB_SCRAPING_DB.SILVER.BOOKS
ORDER BY PRICE_GBP ASC
LIMIT 1;

-- ==========================================================
-- RESULTADO:
--
-- Los datos extraídos mediante web scraping fueron almacenados
-- inicialmente en BRONZE, limpiados y tipificados en SILVER,
-- y finalmente agregados en GOLD para análisis.
--
-- FLOW:
-- WEB -> PYTHON -> CSV -> BRONZE -> SILVER -> GOLD -> ANALYTICS
-- ==========================================================