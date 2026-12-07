USE movie_rental_dw;

-- 01_top_rented_films
SELECT
    f.Title,
    SUM(r.RentalCount) AS TotalRentals
FROM FactRental r
JOIN DimFilm f
    ON r.FilmKey = f.FilmKey
GROUP BY f.FilmID, f.Title
ORDER BY TotalRentals DESC, f.FilmID
LIMIT 10;

-- 02_category_revenue
SELECT
    c.CategoryName,
    ROUND(
        SUM(p.PaymentAmount * b.AllocationWeight),
        2
    ) AS TotalRevenue
FROM FactPayment p
JOIN BridgeFilmCategory b
    ON p.FilmKey = b.FilmKey
JOIN DimCategory c
    ON b.CategoryKey = c.CategoryKey
GROUP BY c.CategoryID, c.CategoryName
ORDER BY TotalRevenue DESC;

-- 03_store_revenue
SELECT
    s.StoreID,
    s.City,
    s.Country,
    SUM(p.PaymentAmount) AS TotalRevenue
FROM FactPayment p
JOIN DimStore s
    ON p.StoreKey = s.StoreKey
GROUP BY s.StoreID, s.City, s.Country
ORDER BY TotalRevenue DESC;

-- 04_top_customers
SELECT
    c.CustomerID,
    c.FullName,
    SUM(r.RentalCount) AS TotalRentals
FROM FactRental r
JOIN DimCustomer c
    ON r.CustomerKey = c.CustomerKey
GROUP BY c.CustomerID, c.FullName
ORDER BY TotalRentals DESC, c.CustomerID
LIMIT 10;

-- 05_monthly_revenue
SELECT
    CONCAT(d.Year, '-', LPAD(d.Month, 2, '0')) AS Period,
    SUM(p.PaymentAmount) AS TotalRevenue
FROM FactPayment p
JOIN DimDate d
    ON p.PaymentDateKey = d.DateKey
WHERE d.FullDate IS NOT NULL
GROUP BY d.Year, d.Month
ORDER BY d.Year, d.Month;

-- 06_quarterly_revenue
SELECT
    CONCAT(d.Year, '-Q', d.Quarter) AS Period,
    SUM(p.PaymentAmount) AS TotalRevenue
FROM FactPayment p
JOIN DimDate d
    ON p.PaymentDateKey = d.DateKey
WHERE d.FullDate IS NOT NULL
GROUP BY d.Year, d.Quarter
ORDER BY d.Year, d.Quarter;

-- 07_yearly_revenue
SELECT
    d.Year,
    SUM(p.PaymentAmount) AS TotalRevenue
FROM FactPayment p
JOIN DimDate d
    ON p.PaymentDateKey = d.DateKey
WHERE d.FullDate IS NOT NULL
GROUP BY d.Year
ORDER BY d.Year;

-- 08_staff_rentals
SELECT
    s.StaffID,
    s.FullName,
    SUM(r.RentalCount) AS TotalRentals
FROM FactRental r
JOIN DimStaff s
    ON r.StaffKey = s.StaffKey
GROUP BY s.StaffID, s.FullName
ORDER BY TotalRentals DESC;

-- 09_average_rental_duration
SELECT
    COUNT(RentalDuration) AS CompletedRentals,
    ROUND(AVG(RentalDuration), 4) AS AverageDuration
FROM FactRental;

-- 09_average_duration_by_store
SELECT
    s.StoreID,
    ROUND(AVG(r.RentalDuration), 4) AS AverageDuration
FROM FactRental r
JOIN DimStore s
    ON r.StoreKey = s.StoreKey
WHERE r.RentalDuration IS NOT NULL
GROUP BY s.StoreID
ORDER BY s.StoreID;

-- 10_late_returned_films
SELECT
    f.Title,
    SUM(r.LateReturnFlag) AS LateReturns
FROM FactRental r
JOIN DimFilm f
    ON r.FilmKey = f.FilmKey
WHERE r.LateReturnFlag = 1
GROUP BY f.FilmID, f.Title
ORDER BY LateReturns DESC, f.FilmID
LIMIT 10;

