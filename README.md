# TutorialPowerBI – Repositorio de imágenes auxiliares

Imágenes y tabla auxiliar para consumir desde Power BI (y Excel / dataflows).

## Estructura

- `img/` – imágenes (PNG recomendado; SVG solo si se activa GitHub Pages).
- `data/auxiliar.csv` – tabla auxiliar (separador `;`, UTF-8).
- `powerquery/AuxiliarImagenes.pq` – consulta M lista para pegar en Power BI.

## Tabla auxiliar

| Campo | Descripción |
|---|---|
| Tipo | Categoría del recurso (Logo, Icono, …) |
| Definición | Descripción del recurso |
| Auxiliar | Campo auxiliar libre |
| Archivo | Nombre del archivo dentro de `img/` |
| Fecha actualización | Fecha ISO `aaaa-mm-dd` |
| Novedad | Sí / No |

`URL imagen` no está en el CSV: se calcula en Power Query a partir de `Archivo`.

## URLs

- CSV: `https://raw.githubusercontent.com/JuanNaya/TutorialPowerBI/main/data/auxiliar.csv`
- Imagen: `https://raw.githubusercontent.com/JuanNaya/TutorialPowerBI/main/img/<archivo>`

## Añadir una imagen

1. Subir el archivo a `img/`.
2. Añadir una línea en `data/auxiliar.csv`.
3. Commit. Power BI lo recoge en el siguiente refresco.

## Uso en Power BI

Columna `URL imagen` → Categoría de datos: **URL de imagen**.
