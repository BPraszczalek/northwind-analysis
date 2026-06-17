USE NORTHWND;

/* =========================================================
1. Wyświetl WYŁĄCZNIE (w podanej kolejności):
- identyfikator pracownika,
- imię pracownika,
- nazwisko pracownika

pracowników, którzy nie odpowiadają przed nikim.
========================================================= */

SELECT EmployeeID, FirstName, LastName
FROM Employees e
WHERE ReportsTo IS NULL;

/* =========================================================
2. Wyświetl WYŁĄCZNIE (w podanej kolejności):
- nazwę kategorii,
- liczbę przypisanych produktów

dla wszystkich kategorii produktów.
========================================================= */

SELECT cat.CategoryName, COUNT(p.ProductID) AS 'przypisane produkty' 
FROM Products p
JOIN Categories cat ON p.CategoryID = cat.CategoryID
GROUP BY cat.CategoryName;

/* =========================================================
3. Wyświetl WYŁĄCZNIE (w podanej kolejności):
- numer zamówienia,
- nazwę firmy klienta,
- datę zamówienia

dla najstarszego zamówienia.

Zastosuj JOIN.
========================================================= */

CREATE VIEW G5_69607.vw_L05_Z3 AS
SELECT TOP 1 o.OrderID, c.CompanyName, o.OrderDate
FROM Orders o 
JOIN Customers c ON c.CustomerID = o.CustomerID
ORDER BY o.OrderDate ASC;

/* =========================================================
4. Wyświetl WYŁĄCZNIE (w podanej kolejności):
- numer zamówienia,
- nazwę firmy klienta,
- datę zamówienia

dla najnowszego zamówienia.

Zastosuj JOIN.
========================================================= */

SELECT TOP 1 o.OrderID, c.CompanyName, o.OrderDate
FROM Orders o 
JOIN Customers c ON c.CustomerID = o.CustomerID
ORDER BY o.OrderDate DESC;

/* =========================================================
5. Wyświetl WYŁĄCZNIE (w podanej kolejności):
- imię pracownika,
- nazwisko pracownika,
- adres pracownika,
- miasto pracownika,
- region pracownika

pracowników, którzy obsługiwali zamówienia
dostarczane do Belgii (Belgium).
========================================================= */

SELECT e.FirstName, e.LastName, e.Address, e.City, e.Region
FROM Employees e
JOIN Orders o ON o.EmployeeID = e.EmployeeID
WHERE o.ShipCountry = 'Belgium';

/* =========================================================
6. Wyświetl WYŁĄCZNIE (w podanej kolejności):
- imię pracownika,
- nazwisko pracownika,
- nazwę firmy klienta

dla zamówień, które zostały wysłane przez firmę
"Speedy Express" do klientów mieszkających
w Brukseli (Bruxelles).
========================================================= */

SELECT e.LastName, e.FirstName, c.CompanyName
FROM Employees e 
JOIN Orders o ON e.EmployeeID = o.EmployeeID
JOIN Customers c ON c.CustomerID = o.CustomerID
JOIN Shippers s ON o.ShipVia = s.ShipperID
WHERE c.City = 'Bruxelles'
AND s.CompanyName = 'Speedy Express';

/* =========================================================
7. Wyświetl WYŁĄCZNIE (w podanej kolejności):
- stanowisko pracownika,
- imię pracownika,
- nazwisko pracownika

pracowników, którzy sprzedali przynajmniej
jeden z produktów:
- "Gravad Lax"
- "Mishi Kobe Niku"

Usuń duplikaty wyników.
========================================================= */

SELECT DISTINCT e.Title, e.FirstName, e.LastName
FROM Employees e
JOIN Orders o ON o.EmployeeID = e.EmployeeID
JOIN [Order Details] od ON od.OrderID = o.OrderID
JOIN Products p ON p.ProductID = od.ProductID
WHERE ProductName = 'Gravad Lax' OR ProductName = 'Mishi Kobe niku'

/* =========================================================
8. Wyświetl WYŁĄCZNIE:
- nazwę produktu

produktów kupionych przez klientów
mieszkających w Londynie (London).

Usuń duplikaty wyników.
========================================================= */

SELECT DISTINCT p.ProductName
FROM Products p
JOIN [Order Details] od ON p.ProductID = od.ProductID
JOIN Orders o ON o.OrderID = od.OrderID
JOIN Customers c ON c.CustomerID = o.CustomerID
WHERE c.City = 'London';

/* =========================================================
9. Wyświetl WYŁĄCZNIE (w podanej kolejności):
- nazwę kategorii,
- średnią cenę produktów

dla każdej kategorii.
========================================================= */

SELECT cat.CategoryName, AVG(p.UnitPrice) AS Średnia
FROM categories cat
JOIN Products p ON cat.CategoryID = p.CategoryID
GROUP BY (cat.CategoryName);

/* =========================================================
10. Wyświetl WYŁĄCZNIE (w podanej kolejności):
- nazwę kategorii,
- średnią cenę produktów

dla kategorii, których średnia cena
produktów jest większa niż 30.
========================================================= */

SELECT cat.CategoryName, AVG(p.UnitPrice) AS Średnia
FROM categories cat
JOIN Products p ON cat.CategoryID = p.CategoryID
GROUP BY (cat.CategoryName)
HAVING AVG(p.UnitPrice) > 30;