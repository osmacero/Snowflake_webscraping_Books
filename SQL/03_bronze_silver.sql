-- ==========================================================
-- EJERCICIO 03 - BRONZE TO SILVER
-- Objetivo:
-- Limpiar y transformar los datos obtenidos por web scraping
-- desde BRONZE.BOOKS_RAW hacia una tabla SILVER.
-- ==========================================================

-- 1. Crear esquema SILVER

CREATE SCHEMA IF NOT EXISTS WEB_SCRAPING_DB.SILVER;


-- 2. Crear tabla limpia

CREATE OR REPLACE TABLE WEB_SCRAPING_DB.SILVER.BOOKS AS

SELECT
    TITLE,

    TRY_TO_DECIMAL(
        REGEXP_REPLACE(PRICE_RAW, '[^0-9.]', ''),
        10,
        2
    ) AS PRICE_GBP,

    RATING,
    AVAILABILITY,
    PRODUCT_URL

FROM WEB_SCRAPING_DB.BRONZE.BOOKS_RAW;


-- 3. Validar resultado

SELECT *
FROM WEB_SCRAPING_DB.SILVER.BOOKS;