USE hospital;
GO

-- Crear la tabla

IF OBJECT_ID('dbo.sensor_readings', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.sensor_readings (
        reading_id INT IDENTITY(1,1) PRIMARY KEY,
        paciente_id INT NOT NULL,
        reading_timestamp DATETIME NOT NULL,
        ecg_signal FLOAT NOT NULL,
        pulse_rate INT NOT NULL
    );
END;
GO

-- Habilidar CDC en la tabla

IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE object_id = OBJECT_ID('dbo.sensor_readings') AND is_tracked_by_cdc = 1)
BEGIN
    EXEC sys.sp_cdc_enable_table
        @source_schema = N'dbo',
        @source_name = N'sensor_readings',
        @role_name = NULL,
        @supports_net_changes = 0;
END;
GO

-- Insertar datos

IF NOT EXISTS (SELECT 1 FROM dbo.sensor_readings)
BEGIN
    INSERT INTO dbo.sensor_readings (
        paciente_id,
        reading_timestamp,
        ecg_signal,
        pulse_rate
    )
    VALUES
        -- Valores normales
        (101, GETDATE(), 0.85, 72),
        (102, GETDATE(), 0.90, 80),
        (103, GETDATE(), 0.78, 65),

        -- Valores anómalos (pulso < 40)
        (104, GETDATE(), 0.88, 35),
        (105, GETDATE(), 0.92, 38),

        -- Valores anómalos (pulso > 180)
        (106, GETDATE(), 0.95, 190),
        (107, GETDATE(), 0.87, 200);
END;
GO
