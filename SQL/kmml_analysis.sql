-- KMML Gas Leak Hazard Analysis

-- 1 Create evacuation zone
CREATE TABLE kmml_evacuation_zone AS
SELECT ST_Buffer(geom,5000) AS geom
FROM kmml_site;

-- 2 Identify villages in evacuation zone
CREATE TABLE kmml_evacuated_villages AS
SELECT v.*
FROM villages v
JOIN kmml_evacuation_zone z
ON ST_Intersects(v.way,z.geom);

-- 3 Find nearest hospital
CREATE TABLE village_hospital_assignment AS
SELECT
v.name AS village,
h.name AS nearest_hospital,
ST_Distance(v.way,h.way)/1000 AS distance_km
FROM kmml_evacuated_villages v
JOIN LATERAL (
    SELECT name, way
    FROM kmml_safe_hospitals
    ORDER BY v.way <-> way
    LIMIT 1
) h ON TRUE;