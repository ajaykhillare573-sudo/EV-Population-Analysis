-- Table: ev (created in the notebook, section "SQL Analysis")

-- 1. Overall KPIs
SELECT COUNT(*) AS total_evs, COUNT(DISTINCT make) AS makes,
       ROUND(100.0*SUM(ev_type='BEV')/COUNT(*),2) AS bev_share_pct
FROM ev;

-- 2. Top 10 makes with market share
SELECT make, COUNT(*) AS vehicles,
       ROUND(100.0*COUNT(*)/SUM(COUNT(*)) OVER (),2) AS share_pct
FROM ev GROUP BY make ORDER BY vehicles DESC LIMIT 10;

-- 3. Vehicles by model year and type
SELECT model_year, SUM(ev_type='BEV') AS bev, SUM(ev_type='PHEV') AS phev
FROM ev GROUP BY model_year ORDER BY model_year;

-- 4. Top 10 counties (Washington)
SELECT county, COUNT(*) AS vehicles FROM ev
WHERE state='WA' GROUP BY county ORDER BY vehicles DESC LIMIT 10;

-- 5. Best selling model of each of the top 5 makes
WITH m AS (
  SELECT make, model, COUNT(*) AS vehicles,
         RANK() OVER (PARTITION BY make ORDER BY COUNT(*) DESC) AS rnk,
         SUM(COUNT(*)) OVER (PARTITION BY make) AS make_total
  FROM ev GROUP BY make, model)
SELECT make, model, vehicles FROM m WHERE rnk=1 ORDER BY make_total DESC LIMIT 5;

-- 6. Average known electric range by type and model year
SELECT model_year, ev_type, ROUND(AVG(electric_range),1) AS avg_range, COUNT(*) AS n
FROM ev WHERE electric_range IS NOT NULL
GROUP BY model_year, ev_type ORDER BY model_year, ev_type;
