-- SQLite - open retail.sqlite
SELECT COUNT(DISTINCT TransactionID) AS transactions, SUM(Quantity) AS units, ROUND(SUM(TotalPrice),2) AS revenue FROM transactions;

-- Analysis by Product
SELECT Product, ROUND(SUM(TotalPrice),2) AS revenue, COUNT(DISTINCT TransactionID) AS transactions, SUM(Quantity) AS units FROM transactions GROUP BY Product ORDER BY revenue DESC;

-- Analysis by Location
SELECT Location, ROUND(SUM(TotalPrice),2) AS revenue, COUNT(DISTINCT TransactionID) AS transactions, SUM(Quantity) AS units FROM transactions GROUP BY Location ORDER BY revenue DESC;

-- Analysis by StoreID
SELECT StoreID, ROUND(SUM(TotalPrice),2) AS revenue, COUNT(DISTINCT TransactionID) AS transactions, SUM(Quantity) AS units FROM transactions GROUP BY StoreID ORDER BY revenue DESC;

-- Analysis by PaymentType
SELECT PaymentType, ROUND(SUM(TotalPrice),2) AS revenue, COUNT(DISTINCT TransactionID) AS transactions, SUM(Quantity) AS units FROM transactions GROUP BY PaymentType ORDER BY revenue DESC;

-- Analysis by TimeOfDay
SELECT TimeOfDay, ROUND(SUM(TotalPrice),2) AS revenue, COUNT(DISTINCT TransactionID) AS transactions, SUM(Quantity) AS units FROM transactions GROUP BY TimeOfDay ORDER BY revenue DESC;

-- Analysis by DayOfWeek
SELECT DayOfWeek, ROUND(SUM(TotalPrice),2) AS revenue, COUNT(DISTINCT TransactionID) AS transactions, SUM(Quantity) AS units FROM transactions GROUP BY DayOfWeek ORDER BY revenue DESC;

-- Analysis by Month
SELECT Month, ROUND(SUM(TotalPrice),2) AS revenue, COUNT(DISTINCT TransactionID) AS transactions, SUM(Quantity) AS units FROM transactions GROUP BY Month ORDER BY revenue DESC;

-- Analysis by Year
SELECT Year, ROUND(SUM(TotalPrice),2) AS revenue, COUNT(DISTINCT TransactionID) AS transactions, SUM(Quantity) AS units FROM transactions GROUP BY Year ORDER BY revenue DESC;

-- Analysis by Cashier
SELECT Cashier, ROUND(SUM(TotalPrice),2) AS revenue, COUNT(DISTINCT TransactionID) AS transactions, SUM(Quantity) AS units FROM transactions GROUP BY Cashier ORDER BY revenue DESC;

-- Analysis by StoreManager
SELECT StoreManager, ROUND(SUM(TotalPrice),2) AS revenue, COUNT(DISTINCT TransactionID) AS transactions, SUM(Quantity) AS units FROM transactions GROUP BY StoreManager ORDER BY revenue DESC;
