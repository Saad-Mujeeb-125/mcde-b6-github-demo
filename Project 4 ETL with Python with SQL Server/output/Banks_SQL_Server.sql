-- SQL Server migration script generated from the SQLite Banks database
IF DB_ID(N'BanksDB') IS NULL
BEGIN
    CREATE DATABASE BanksDB;
END;
GO

USE BanksDB;
GO

IF OBJECT_ID(N'dbo.Largest_banks', N'U') IS NOT NULL
    DROP TABLE dbo.Largest_banks;
GO

CREATE TABLE dbo.Largest_banks
(
    [Rank] INT,
    [Bank name] NVARCHAR(200),
    [Market cap (US$ billion)] DECIMAL(18, 2),
    [MC_GBP_Billion] DECIMAL(18, 2),
    [MC_EUR_Billion] DECIMAL(18, 2),
    [MC_INR_Billion] DECIMAL(18, 2)
);
GO

INSERT INTO dbo.Largest_banks
(
    [Rank], [Bank name], [Market cap (US$ billion)],
    [MC_GBP_Billion], [MC_EUR_Billion], [MC_INR_Billion]
)
VALUES
(1, N'JPMorgan Chase', 432.92, 346.34, 419.93, 36798.2),
(2, N'Bank of America', 231.52, 185.22, 224.57, 19679.2),
(3, N'Industrial and Commercial Bank of China', 194.56, 155.65, 188.72, 16537.6),
(4, N'Agricultural Bank of China', 160.68, 128.54, 155.86, 13657.8),
(5, N'HDFC Bank', 157.91, 126.33, 153.17, 13422.35),
(6, N'Wells Fargo', 155.87, 124.7, 151.19, 13248.95),
(7, N'HSBC Holdings PLC', 148.9, 119.12, 144.43, 12656.5),
(8, N'Morgan Stanley', 140.83, 112.66, 136.61, 11970.55),
(9, N'China Construction Bank', 139.82, 111.86, 135.63, 11884.7),
(10, N'Bank of China', 136.81, 109.45, 132.71, 11628.85);
GO

-- Verify imported data
SELECT * FROM dbo.Largest_banks ORDER BY [Rank];
GO
