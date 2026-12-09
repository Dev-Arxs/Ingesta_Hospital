DECLARE @fecha DATETIME;

SELECT @fecha = MIN(reading_timestamp)
FROM dbo.sensor_readings
WHERE paciente_id = 101;

INSERT INTO dbo.sensor_readings (
    paciente_id,
    reading_timestamp,
    ecg_signal,
    pulse_rate
)
VALUES
    -- Nueva lectura normal
    (101, @fecha, 0.95, 88),

    -- Nueva lectura anómala
    (101, @fecha, 0.90, 190),

    -- Registro corrupto
    (108, GETDATE(), 0.80, -10);
GO
