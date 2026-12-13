--1 accident by severity 
SELECT
    s.Accident_Severity,
    COUNT(*) AS Accident_Count
FROM Fact_Accident f
JOIN Dim_Severity s
    ON f.SeverityKey = s.SeverityKey
GROUP BY s.Accident_Severity
ORDER BY Accident_Count DESC;

--2 Accidents by Vehicle Type
SELECT
    v.Vehicle_Type,
    COUNT(*) AS Accident_Count
FROM Fact_Accident f
JOIN Dim_Vehicle v
    ON f.VehicleKey = v.VehicleKey
GROUP BY v.Vehicle_Type
ORDER BY Accident_Count DESC;

--3 Accidents by Road Type
SELECT
    r.Road_Type,
    COUNT(*) AS Accident_Count
FROM Fact_Accident f
JOIN Dim_Road r
    ON f.RoadKey = r.RoadKey
GROUP BY r.Road_Type
ORDER BY Accident_Count DESC;

--4 Accidents by Urban/Rural
SELECT
    l.Urban_or_Rural_Area,
    COUNT(*) AS Accident_Count
FROM Fact_Accident f
JOIN Dim_Location l
    ON f.LocationKey = l.LocationKey
GROUP BY l.Urban_or_Rural_Area
ORDER BY Accident_Count DESC;

--5 Vehicle Type + Severity
SELECT
    v.Vehicle_Type,
    s.Accident_Severity,
    COUNT(*) AS Accident_Count
FROM Fact_Accident f
JOIN Dim_Vehicle v
    ON f.VehicleKey = v.VehicleKey
JOIN Dim_Severity s
    ON f.SeverityKey = s.SeverityKey
GROUP BY
    v.Vehicle_Type,
    s.Accident_Severity
ORDER BY
    v.Vehicle_Type,
    Accident_Count DESC;

--6 Road Type + Severity
SELECT
    r.Road_Type,
    s.Accident_Severity,
    COUNT(*) AS Accident_Count
FROM Fact_Accident f
JOIN Dim_Road r
    ON f.RoadKey = r.RoadKey
JOIN Dim_Severity s
    ON f.SeverityKey = s.SeverityKey
GROUP BY
    r.Road_Type,
    s.Accident_Severity
ORDER BY
    r.Road_Type,
    Accident_Count DESC;

--7 Total Casualties by Vehicle Type
SELECT
    v.Vehicle_Type,
    SUM(f.Number_of_Casualties) AS Total_Casualties
FROM Fact_Accident f
JOIN Dim_Vehicle v
    ON f.VehicleKey = v.VehicleKey
GROUP BY v.Vehicle_Type
ORDER BY Total_Casualties DESC;

--8 Average Casualties by Road Type
SELECT
    r.Road_Type,
    AVG(CAST(f.Number_of_Casualties AS FLOAT)) AS Avg_Casualties
FROM Fact_Accident f
JOIN Dim_Road r
    ON f.RoadKey = r.RoadKey
GROUP BY r.Road_Type
ORDER BY Avg_Casualties DESC;
-- 9 Vehicle Types with More Than 1,000 Accidents
SELECT
    v.Vehicle_Type,
    COUNT(*) AS Accident_Count
FROM Fact_Accident f
JOIN Dim_Vehicle v
    ON f.VehicleKey = v.VehicleKey
GROUP BY v.Vehicle_Type
HAVING COUNT(*) > 1000
ORDER BY Accident_Count DESC;

-- 10. Accidents by Day of Week
SELECT
    DATENAME(WEEKDAY, d.Accident_Date) AS Day_of_Week,
    COUNT(*) AS Accident_Count
FROM Fact_Accident f
JOIN Dim_Date d
    ON f.DateKey = d.DateKey
GROUP BY
    DATENAME(WEEKDAY, d.Accident_Date)
ORDER BY Accident_Count DESC;

--11 Urban vs Rural Analysis
SELECT
    l.Urban_or_Rural_Area,
    COUNT(*) AS Total_Accidents,
    SUM(f.Number_of_Casualties) AS Total_Casualties,
    AVG(CAST(f.Number_of_Casualties AS FLOAT)) AS Avg_Casualties
FROM Fact_Accident f
JOIN Dim_Location l
    ON f.LocationKey = l.LocationKey
GROUP BY l.Urban_or_Rural_Area
ORDER BY Total_Accidents DESC;

--12 Speed Limit + Severity
SELECT
    f.Speed_limit,
    s.Accident_Severity,
    COUNT(*) AS Accident_Count
FROM Fact_Accident f
JOIN Dim_Severity s
    ON f.SeverityKey = s.SeverityKey
GROUP BY
    f.Speed_limit,
    s.Accident_Severity
ORDER BY
    f.Speed_limit,
    Accident_Count DESC;

--13 Road Type + Weather + Light Conditions + Casualties
SELECT
    r.Road_Type,
    r.Weather_Conditions,
    r.Light_Conditions,
    COUNT(*) AS Accident_Count,
    SUM(f.Number_of_Casualties) AS Total_Casualties,
    AVG(CAST(f.Number_of_Casualties AS FLOAT)) AS Avg_Casualties
FROM Fact_Accident f
JOIN Dim_Road r
    ON f.RoadKey = r.RoadKey
GROUP BY
    r.Road_Type,
    r.Weather_Conditions,
    r.Light_Conditions
ORDER BY Avg_Casualties DESC;

--14 Vehicle Types with More Than 1,000 Accident
SELECT
    v.Vehicle_Type,
    COUNT(*) AS Accident_Count
FROM Fact_Accident f
JOIN Dim_Vehicle v
    ON f.VehicleKey = v.VehicleKey
GROUP BY v.Vehicle_Type
HAVING COUNT(*) > 1000
ORDER BY Accident_Count DESC;

--15 Accidents by Month
SELECT
    YEAR(d.Accident_Date) AS Accident_Year,
    MONTH(d.Accident_Date) AS Accident_Month,
    COUNT(*) AS Accident_Count
FROM Fact_Accident f
JOIN Dim_Date d
    ON f.DateKey = d.DateKey
GROUP BY
    YEAR(d.Accident_Date),
    MONTH(d.Accident_Date)
ORDER BY
    Accident_Year,
    Accident_Month;