CREATE DATABASE IF NOT EXISTS eeo1;
USE eeo1;

DROP TABLE IF EXISTS eeo1_puf;
CREATE TABLE eeo1_puf (
  Nation VARCHAR(100),
  Region VARCHAR(100),
  Division VARCHAR(100),
  State VARCHAR(100),
  CBSA VARCHAR(100),
  County VARCHAR(200),
  NAICS2 VARCHAR(10),
  NAICS2_Name VARCHAR(200),
  NAICS3 VARCHAR(10),
  NAICS3_Name VARCHAR(300),
  Establishments BIGINT,
  TOTAL10 BIGINT,
  WHT10 BIGINT,
  BLKT10 BIGINT,
  HISPT10 BIGINT,
  ASIANT10 BIGINT,
  AIANT10 BIGINT,
  nhopiT10 BIGINT,
  tomrT10 BIGINT,
  MT10 BIGINT,
  FT10 BIGINT,
  load_ts TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

USE eeo1;
SELECT COUNT(*) FROM eeo1_puf;
SELECT SUM(TOTAL10) AS total_employees FROM eeo1_puf;
SELECT * FROM eeo1_puf LIMIT 10;

CREATE INDEX idx_naics3 ON eeo1_puf (NAICS3);
CREATE INDEX idx_naics2 ON eeo1_puf (NAICS2);
CREATE INDEX idx_total10 ON eeo1_puf (TOTAL10);
SHOW INDEX FROM eeo1_puf;

DROP TABLE IF EXISTS industry_summary;
CREATE TABLE industry_summary AS
SELECT
  NAICS2, NAICS2_Name, NAICS3, NAICS3_Name,
  SUM(COALESCE(Establishments,0)) AS n_establishments,
  SUM(COALESCE(TOTAL10,0)) AS total_emp,
  SUM(COALESCE(WHT10,0))   AS white,
  SUM(COALESCE(BLKT10,0))  AS black,
  SUM(COALESCE(HISPT10,0)) AS hispanic,
  SUM(COALESCE(ASIANT10,0)) AS asian,
  SUM(COALESCE(AIANT10,0))  AS native,
  SUM(COALESCE(nhopiT10,0)) AS nhopi,
  SUM(COALESCE(tomrT10,0))  AS two_more,
  SUM(COALESCE(MT10,0)) AS men,
  SUM(COALESCE(FT10,0)) AS women
FROM eeo1_puf
GROUP BY NAICS2, NAICS2_Name, NAICS3, NAICS3_Name;
SELECT COUNT(*) AS industry_rows FROM indstry_summary;
use eeo1;
show tables;
select * from industry_summary;
SELECT COUNT(*) FROM industry_summary;


DROP TABLE IF EXISTS industry_metrics;

DROP TABLE IF EXISTS industry_metrics;

CREATE TABLE industry_metrics AS
SELECT
  *,
  white/NULLIF(total_emp,0) AS pct_white,
  black/NULLIF(total_emp,0) AS pct_black,
  hispanic/NULLIF(total_emp,0) AS pct_hispanic,
  asian/NULLIF(total_emp,0) AS pct_asian,
  women/NULLIF(total_emp,0) AS pct_women,
  men/NULLIF(total_emp,0) AS pct_men,
  GREATEST(white, black, hispanic, asian) / NULLIF(total_emp,0) AS dominant_pct,
  CASE
    WHEN GREATEST(white, black, hispanic, asian) = white THEN 'white'
    WHEN GREATEST(white, black, hispanic, asian) = black THEN 'black'
    WHEN GREATEST(white, black, hispanic, asian) = hispanic THEN 'hispanic'
    WHEN GREATEST(white, black, hispanic, asian) = asian THEN 'asian'
    ELSE 'other'
  END AS dominant_race
FROM industry_summary;

SELECT COUNT(*) FROM industry_metrics;

SELECT * FROM industry_metrics LIMIT 5;

SELECT
  (SELECT COUNT(*) FROM eeo1_puf) AS raw_rows,
  (SELECT COUNT(*) FROM industry_summary) AS summary_rows,
  (SELECT COUNT(*) FROM industry_metrics) AS metrics_rows;
  
  
  SELECT NAICS3, NAICS3_Name, total_emp, pct_white, pct_black, pct_hispanic, pct_asian, pct_women, pct_men, dominant_race, dominant_pct
FROM industry_metrics
ORDER BY total_emp DESC
LIMIT 20;




-- Sum of industry-level total_emp should equal raw dataset sum (or be extremely close)
SELECT
  (SELECT SUM(TOTAL10) FROM eeo1_puf) AS raw_total_employees,
  (SELECT SUM(total_emp) FROM industry_summary) AS summary_total_employees;

USE eeo1;
CREATE TEMPORARY TABLE tmp_ind AS
SELECT * FROM industry_metrics;
SELECT COUNT(*) FROM tmp_ind;
SELECT * FROM tmp_ind LIMIT 5;


WITH base AS (
  SELECT NAICS3, NAICS3_Name, total_emp,
         COALESCE(white,0) AS white,
         COALESCE(black,0) AS black,
         COALESCE(hispanic,0) AS hispanic,
         COALESCE(asian,0) AS asian,
         COALESCE(women,0) AS women,
         COALESCE(men,0) AS men
  FROM industry_summary
),
pct AS (
  SELECT NAICS3, NAICS3_Name, total_emp,
         white/NULLIF(total_emp,0)  AS pct_white,
         black/NULLIF(total_emp,0)  AS pct_black,
         hispanic/NULLIF(total_emp,0) AS pct_hispanic,
         asian/NULLIF(total_emp,0)  AS pct_asian,
         women/NULLIF(total_emp,0)  AS pct_women,
         men/NULLIF(total_emp,0)    AS pct_men,
         ABS( (women/NULLIF(total_emp,0)) - (men/NULLIF(total_emp,0)) ) AS gender_gap
  FROM base
)
SELECT *
FROM pct
ORDER BY gender_gap DESC
LIMIT 20;



-- national_share and size ranking
SELECT
  NAICS3, NAICS3_Name, total_emp,
  total_emp / SUM(total_emp) OVER() AS national_share,
  RANK() OVER (ORDER BY total_emp DESC) AS size_rank,
  NTILE(4) OVER (ORDER BY total_emp DESC) AS size_quartile
FROM industry_summary
ORDER BY size_rank
LIMIT 30;



SELECT NAICS3, NAICS3_Name, total_emp
FROM industry_summary
WHERE total_emp > (SELECT AVG(total_emp) FROM industry_summary)
ORDER BY total_emp DESC;



SELECT
  NAICS3,
  NAICS3_Name,
  SUM(COALESCE(WHT10,0)) AS white,
  SUM(COALESCE(BLKT10,0)) AS black,
  SUM(COALESCE(HISPT10,0)) AS hispanic,
  SUM(COALESCE(ASIANT10,0)) AS asian,
  SUM(COALESCE(TOTAL10,0)) AS total_emp
FROM eeo1_puf
GROUP BY NAICS3, NAICS3_Name
HAVING GREATEST(
    SUM(COALESCE(WHT10,0)),
    SUM(COALESCE(BLKT10,0)),
    SUM(COALESCE(HISPT10,0)),
    SUM(COALESCE(ASIANT10,0))
) / NULLIF(SUM(COALESCE(TOTAL10,0)),0) >= 0.70
ORDER BY total_emp DESC;


USE eeo1;

DROP TABLE IF EXISTS industry_features;

CREATE TABLE industry_features AS
SELECT 
    s.NAICS2,
    s.NAICS2_Name,
    s.NAICS3,
    s.NAICS3_Name,
    s.n_establishments,
    s.total_emp,
    
    -- percentages from metrics
    m.pct_white,
    m.pct_black,
    m.pct_hispanic,
    m.pct_asian,
    m.pct_women,
    m.pct_men,
    
    -- diversity & dominance
    m.dominant_race,
    m.dominant_pct
    
FROM industry_summary s
JOIN industry_metrics m
    ON s.NAICS3 = m.NAICS3 
    AND s.NAICS3_Name = m.NAICS3_Name;






SELECT * FROM industry_summary;
SELECT * FROM industry_metrics;
select * from industry_features;
show tables;
