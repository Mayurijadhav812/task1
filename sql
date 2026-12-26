

SELECT  z.id AS zone_id,
z.name AS zone_name,
COUNT(p.id) AS total_spaces, 
COALESCE(SUM(CASE WHEN p.occupied = FALSE THEN 1 ELSE 0 END), 0) AS free_spaces
FROM zones z LEFT JOIN parking_spots p ON z.id = p.zone_id
GROUP BY z.id, z.name 
ORDER BY z.id; 
