-- Una lectura anómala pasa a ser normal
UPDATE dbo.sensor_readings
SET pulse_rate = 70
WHERE reading_id = 4;

-- Una lectura válida pasa a ser corrupta
UPDATE dbo.sensor_readings
SET pulse_rate = -5
WHERE reading_id = 5;

-- Eliminación de una lectura
DELETE FROM dbo.sensor_readings
WHERE reading_id = 7;
GO
