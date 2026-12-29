-- Project: Collectibles E-Commerce & Pricing Analysis (Pokémon TCG)
-- Database: MySQL

USE supply_chain; -- pokemon_cards_ultimate_2026

-- ==========================================
-- PART 1: DATA QUALITY AUDIT & CLEANUP
-- ==========================================

-- There were no indexes so I created an 'id' column
ALTER table pokemon_cards_ultimate_2026
add COLUMN id int unsigned not null AUTO_INCREMENT PRIMARY key FIRST;

-- Check missing or invalid prices, currencies, countries, and card numbers
-- Check for any kind of whitespace except for normal space:
SELECT 
  SUM(instr(grading_company,char(8)) > 0) as 'grading_company_backspace', 
  SUM(instr(grading_company,char(9)) > 0) as 'grading_company_tab', 
  SUM(instr(grading_company,char(10)) > 0) as 'grading_company_line_feed', 
  SUM(instr(grading_company,char(13)) > 0) as 'grading_company_carriage_return', 
  SUM(instr(grading_company, unhex('C2A0')) > 0) as 'grading_company_non_breaking_space',
  sum(length(grading_company) - length(trim(grading_company)) > 0) as 'grading_company_leading_trailing_spaces',
  sum(isnull(grading_company)) as 'grading_company_null',
  sum(trim(grading_company) = '') as 'grading_company_empty',
  
  SUM(instr(title,char(8)) > 0) as 'title_backspace', 
  SUM(instr(title,char(9)) > 0) as 'title_tab', 
  SUM(instr(title,char(10)) > 0) as 'title_line_feed', 
  SUM(instr(title,char(13)) > 0) as 'title_carriage_return', 
  SUM(instr(title, unhex('C2A0')) > 0) as 'title_non_breaking_space',
  sum(length(title) - length(trim(title)) > 0) as 'title_leading_trailing_spaces',
  sum(isnull(title)) as 'title_null',
  sum(trim(title) = '') as 'title_empty',
  
  SUM(instr(price_tier_usd,char(8)) > 0) as 'price_tier_usd_backspace', 
  SUM(instr(price_tier_usd,char(9)) > 0) as 'price_tier_usd_tab',
  SUM(instr(price_tier_usd,char(10)) > 0) as 'price_tier_usd_line_feed', 
  SUM(instr(price_tier_usd,char(13)) > 0) as 'price_tier_usd_carriage_return', 
  SUM(instr(price_tier_usd, unhex('C2A0')) > 0) as 'price_tier_usd_non_breaking_space',
  sum(length(price_tier_usd) - length(trim(price_tier_usd)) > 0) as 'price_tier_usd_leading_trailing_spaces',
  sum(isnull(price_tier_usd)) as 'price_tier_usd_null',
  sum(trim(price_tier_usd) = '') as 'price_tier_usd_empty',
  
  SUM(instr(seller_country,char(8)) > 0) as 'seller_country_backspace', 
  SUM(instr(seller_country,char(9)) > 0) as 'seller_country_tab', 
  SUM(instr(seller_country,char(10)) > 0) as 'seller_country_line_feed', 
  SUM(instr(seller_country,char(13)) > 0) as 'seller_country_carriage_return', 
  SUM(instr(seller_country, unhex('C2A0')) > 0) as 'seller_country_non_breaking_space',
  sum(length(seller_country) - length(trim(seller_country)) > 0) as 'seller_country_leading_trailing_spaces',
  sum(isnull(seller_country)) as 'seller_country_null',
  sum(trim(seller_country) = '') as 'seller_country_empty',

  SUM(instr(price_usd,char(8)) > 0) as 'price_usd_backspace', 
  SUM(instr(price_usd,char(9)) > 0) as 'price_usd_tab', 
  SUM(instr(price_usd,char(10)) > 0) as 'price_usd_line_feed', 
  SUM(instr(price_usd,char(13)) > 0) as 'price_usd_carriage_return', 
  SUM(instr(price_usd, unhex('C2A0')) > 0) as 'price_usd_non_breaking_space',
  sum(length(price_usd) - length(trim(price_usd)) > 0) as 'price_usd_leading_trailing_spaces',
  sum(isnull(price_usd)) as 'price_usd_null',
  sum(trim(price_usd) = '') as 'price_usd_empty'
from pokemon_cards_ultimate_2026;

-- Check nulls and min/max bounds on numeric and boolean columns:
select 
  sum(isnull(numeric_grade)) as 'numeric_grade_null',
  min(numeric_grade) as 'numeric_grade_min',
  max(numeric_grade) as 'numeric_grade_max',

  sum(isnull(is_holo)) as 'is_holo_null',
  min(is_holo) as 'is_holo_min',
  max(is_holo) as 'is_holo_max',

  sum(isnull(is_full_art)) as 'is_full_art_null',
  min(is_full_art) as 'is_full_art_min',
  max(is_full_art) as 'is_full_art_max',

  sum(isnull(is_shadowless)) as 'is_shadowless_null',
  min(is_shadowless) as 'is_shadowless_min',
  max(is_shadowless) as 'is_shadowless_max',

  sum(isnull(is_1st_edition)) as 'is_1st_edition_null',
  min(is_1st_edition) as 'is_1st_edition_min',
  max(is_1st_edition) as 'is_1st_edition_max',

  sum(isnull(ships_worldwide)) as 'ships_worldwide_null',
  min(ships_worldwide) as 'ships_worldwide_min',
  max(ships_worldwide) as 'ships_worldwide_max',

  sum(isnull(sale_month)) as 'sale_month_null',
  min(sale_month) as 'sale_month_min',
  max(sale_month) as 'sale_month_max', 

  sum(isnull(sale_year)) as 'sale_year_null',
  min(sale_year) as 'sale_year_min',
  max(sale_year) as 'sale_year_max'
FROM pokemon_cards_ultimate_2026;

-- Fixing year and month with value zero:
update pokemon_cards_ultimate_2026 
set sale_month = null, sale_year = null 
where sale_month = 0 or sale_year = 0;

-- Replacing the non-breaking space with a normal space:
SELECT id, title 
FROM pokemon_cards_ultimate_2026 
WHERE INSTR(HEX(title), 'C2A0') > 0;

update pokemon_cards_ultimate_2026 
set title = REPLACE(title, CONVERT((unhex('C2A0')) USING utf8mb4), ' ') 
where id = 91;

-- Normalizing empty rows
update pokemon_cards_ultimate_2026 
set grading_company = null 
where trim(grading_company) = '';

-- Check for leading and trailing spaces:
SELECT 
  length(title) as 'title_length', 
  length(trim(title)) as 'title_trim_length' 
from pokemon_cards_ultimate_2026 
where length(title) > length(trim(title));

-- Check for duplicate rows:
select * 
from pokemon_cards_ultimate_2026 
where id not in (
  select min(id) 
  from pokemon_cards_ultimate_2026 
  group by 
    title, pokemon_name, set_name, card_number, rarity_class, language, 
    category, condition_std, is_graded, grading_company, numeric_grade, 
    is_holo, is_full_art, is_v_card, is_ex_card, is_gx_card, is_promo, 
    is_shadowless, is_1st_edition, is_rainbow, is_gold, price, currency, 
    price_usd, seller_country, seller_listing_count, ships_worldwide, 
    image_count, days_since_sold, sale_month, sale_year
);

-- Checking for nulls and invalid values in the columns going to be queried:
SELECT is_graded, numeric_grade, count(*) 
from pokemon_cards_ultimate_2026 
GROUP by is_graded, numeric_grade 
order by numeric_grade;

-- Fixing incorrect values:
UPDATE pokemon_cards_ultimate_2026 
set numeric_grade = null 
where numeric_grade = 0 and is_graded = 0;

-- Check if price_usd, 'days_since_sold', 'sale_month', 'numeric_grade' and 'sale_year' contains anything besides numbers and a dot
select days_since_sold, sale_month, price_usd, numeric_grade, sale_year 
from pokemon_cards_ultimate_2026 
where price_usd not REGEXP '^[0-9]+(\\.[0-9]{1,2})?$';

-- 'days_since_sold', 'sale_month', 'price_usd' 'numeric_grade' and 'sale_year' were varchar so I made them int and DECIMAL(10,2):
alter table pokemon_cards_ultimate_2026 
  MODIFY COLUMN days_since_sold int, 
  MODIFY COLUMN sale_month int, 
  MODIFY column price_usd decimal(10,2), 
  MODIFY COLUMN numeric_grade int, 
  MODIFY column sale_year int;

-- Check spelling consistency across grading companies
SELECT grading_company, COUNT(*) AS listings
FROM pokemon_cards_ultimate_2026
GROUP BY grading_company
ORDER BY listings DESC;

-- ==========================================
-- PART 2: BUSINESS QUESTIONS
-- ==========================================

-- Q1: Graded vs. raw pricing
select 
  case 
    when numeric_grade is null then 'Ungraded' 
    when numeric_grade >= 0 then 'Graded' 
  end as 'grade_cat', 
  round(AVG(price_usd), 2) as 'average', 
  COUNT(*) as 'sale volume', 
  MAX(price_usd) as 'highest value sale' 
from pokemon_cards_ultimate_2026 
GROUP by grade_cat;

-- Q2: Grading company & numeric grade premium 
SELECT 
  grading_company, 
  numeric_grade, 
  round(avg(price_usd)) as 'average_price' 
from pokemon_cards_ultimate_2026 
where numeric_grade is not null 
group by grading_company, numeric_grade 
order by avg(price_usd) desc;

-- Q3: Price tier breakdown
SELECT 
  price_tier_usd as 'card_tier', 
  count(*) as 'sales_volume', 
  sum(price_usd) as 'total_revenue' 
from pokemon_cards_ultimate_2026 
GROUP by price_tier_usd 
order by sum(price_usd) desc;

-- Q4: Special print impact: holo, full art, shadowless, 1st edition
-- I excluded every other card to prevent other special print columns from giving inaccurate data
SELECT 
  case 
    when is_holo and is_1st_edition then 'Holo + 1st_edition'
    when is_holo then 'Holo'
    when is_1st_edition then '1st_edition'
  end as 'specials', 
  round(avg(price_usd)) as 'average_price', 
  count(*) as 'sales_volume'
from pokemon_cards_ultimate_2026 
where is_holo = 1 or is_1st_edition = 1 
group by specials;

-- Q5: Seller country & worldwide shipping 
select 
  case 
    when ships_worldwide = 1 then 'Worldwide shipping'
    when ships_worldwide = 0 then 'No worldwide shipping' 
  end as shipping, 
  seller_country, 
  count(*) as 'sales volume' 
from pokemon_cards_ultimate_2026 
GROUP by seller_country, shipping 
order by count(*) desc;

-- Q6: Total revenue and sales volume by condition
SELECT 
    condition_std, 
    count(*) as 'sales_volume',  
    round(avg(price_usd), 2) as 'average_price' 
from pokemon_cards_ultimate_2026 
GROUP by condition_std 
order by average_price desc
