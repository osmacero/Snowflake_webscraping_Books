import requests
from bs4 import BeautifulSoup
import pandas as pd
from urllib.parse import urljoin

# ==========================================================
# EJERCICIO 01 - WEB SCRAPING
# Fuente: Books to Scrape
# Objetivo:
# Extraer los primeros 20 libros de una página web pública
# y convertir los resultados en un DataFrame / CSV.
# ==========================================================

# 1. URL de origen
URL = "https://books.toscrape.com/"

# 2. Descargar el HTML
response = requests.get(URL, timeout=30)
response.raise_for_status()

print("HTTP status:", response.status_code)

# 3. Interpretar el HTML
soup = BeautifulSoup(response.text, "html.parser")

# Cada libro está dentro de article.product_pod
books_html = soup.select("article.product_pod")

print("Books found:", len(books_html))

# 4. Mapa para convertir ratings de texto a número
rating_map = {
    "One": 1,
    "Two": 2,
    "Three": 3,
    "Four": 4,
    "Five": 5
}

# 5. Extraer los datos
books = []

for book in books_html:

    link = book.select_one("h3 a")

    title = link["title"]

    price_raw = (
        book.select_one("p.price_color")
        .get_text(strip=True)
    )

    availability = (
        book.select_one("p.instock.availability")
        .get_text(strip=True)
    )

    rating_class = book.select_one("p.star-rating")["class"]
    rating_text = rating_class[1]
    rating = rating_map[rating_text]

    product_url = urljoin(URL, link["href"])

    books.append({
        "TITLE": title,
        "PRICE_RAW": price_raw,
        "RATING": rating,
        "AVAILABILITY": availability,
        "PRODUCT_URL": product_url
    })

# 6. Crear DataFrame
df = pd.DataFrame(books)

print("\n--- SCRAPED DATA ---")
print(df)

print(f"\nTotal books extracted: {len(df)}")

# 7. Guardar CSV
df.to_csv(
    "books_scraped.csv",
    index=False,
    encoding="utf-8"
)

print("\nFile created: books_scraped.csv")