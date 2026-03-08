# KMML Gas Leak Hazard Analysis (PostGIS)

This project demonstrates how to perform a simple industrial hazard analysis using PostGIS and QGIS.

The scenario models a hypothetical gas leak at the Kerala Minerals and Metals Limited (KMML) industrial complex in Kollam, Kerala.

Using spatial SQL, hazard zones were created and villages within the evacuation area were identified. The nearest hospitals outside the hazard zone were then determined to support emergency response planning.

---

## Workflow

1. Import OpenStreetMap data into PostGIS
2. Generate hazard zones using spatial buffers
3. Identify villages within the evacuation zone
4. Find nearest hospitals using spatial nearest-neighbor queries
5. Visualize results in QGIS

---

## Result

![Hazard Map](map/kmml_emergency_response_map.png)

---

## Technologies Used

- PostGIS
- PostgreSQL
- QGIS
- OpenStreetMap