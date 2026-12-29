# Pokémon TCG Collectibles: E-Commerce & Pricing Analysis

An end-to-end data quality audit, SQL analysis, and Power BI dashboard examining **541 completed Pokémon TCG e-commerce sales** (**$21.59K** gross revenue, **$39.90** average sale price) to identify key pricing drivers and revenue concentration.

**Tech Stack:** MySQL Workbench, Power BI Desktop, GitHub

---

## Dashboard

![Pokémon TCG E-Commerce Pricing Analysis Dashboard](dashboard.png)

Open `pokemon_card_analysis.pbix` in Power BI Desktop to filter KPIs and charts by seller country.

---

## Key Findings

* **Graded vs. Ungraded:** Graded cards sell for roughly **8x** the average price of ungraded cards, though ungraded cards drive far higher unit volume and generate greater total revenue overall.
* **Top Grading Services:** **BGS** commands the highest average sale price across all graders (even with unnumbered `0`-grade slabs included), followed closely by **PSA Grade 9**.
* **Revenue Concentration:** The **Ultra Rare** tier accounts for the lowest unit volume yet generates **more total revenue than all other price tiers combined**.
* **Special Prints:** **Holo-only** listings lead in both average price (**$29**) and volume (**157 sales**), outperforming **1st Edition** (**$14** avg, `21` sales) and **Holo + 1st Edition** (**$11** avg, `6` sales), where the small overlap group consists mainly of lower-tier cards. *(Other rare print flags were excluded from this comparison to avoid skewing a standard baseline.)*
* **Worldwide Shipping:** Listings offering **worldwide shipping** capture at least **twice**—and in several countries several times—the sales volume of domestic-only listings.
* **Condition vs. Revenue:** **Near Mint** cards drive the highest unit sales volume, whereas **Graded** condition delivers substantially higher total revenue despite representing a fraction of total transactions.

---

## Data Quality Audit & Cleaning

Dataset: `541` rows × `32` columns (`pokemon_cards_ultimate_2026`, May 2026). Prior to analysis, the dataset underwent a structured QA audit and cleanup in MySQL (`pokemon_card_analysis.sql`):

* **Primary Key Setup:** Added an `AUTO_INCREMENT` primary key (`id`) to support row-level tracking, safe updates, and duplicate detection.
* **Whitespace & Encoding Audit:** Scanned text and price fields for hidden control characters (`CHAR(8)`–`CHAR(13)`), non-breaking spaces (`UNHEX('C2A0')`), and leading/trailing spaces; sanitized a non-breaking space in `title` (`id = 91`) using `REPLACE` and `CONVERT(... USING utf8mb4)`.
* **Validation & Duplicate Checks:** Audited numeric/boolean flags for `NULL` counts and `MIN`/`MAX` boundary anomalies, validated numeric strings via regex (`^[0-9]+(\.[0-9]{1,2})?$`), verified `grading_company` spelling consistency, and confirmed zero duplicate rows across all `31` original attributes.
* **Normalization & Type Casting:** Standardized blank strings in `grading_company`, placeholder `0` grades on ungraded rows (`is_graded = 0`), and invalid `0` dates (`sale_month`/`sale_year`) to `NULL`; cast `price_usd` to `DECIMAL(10,2)` and integer fields to `INT`. All monetary aggregations used normalized `price_usd`.

---

## Limitations & Next Steps

* **Single-Month Snapshot:** Recorded sales are concentrated in **May 2026**, preventing multi-month seasonality analysis.
* **Small Subgroup Samples:** Certain intersections (such as the `6` Holo + 1st Edition listings) are small and more sensitive to individual listing prices.
* **Next Steps:** Expand data collection across multiple months, test price differences for statistical significance, and build a baseline price-prediction model in Python.

---

## Repository Structure

* **README.md** — Project overview, key findings, and data cleaning summary
* **pokemon_card_analysis.sql** — MySQL data quality audit, cleaning script, and 6 analytical queries
* **pokemon_card_analysis.pbix** — Power BI Desktop interactive dashboard
* **dashboard.png** — High-resolution dashboard export
