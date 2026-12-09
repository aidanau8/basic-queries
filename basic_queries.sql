-- 1. Products are stored in the Products table.

SELECT *
FROM northwind.Products;

-- 2. Product id, name, and unit price of every product
SELECT ProductID, ProductName, UnitPrice
FROM northwind.Products;

-- 3. Same as above, sorted ascending by price
SELECT ProductID, ProductName, UnitPrice
FROM northwind.Products
ORDER BY UnitPrice ASC;

-- 4. Products with unit price of $7.50 or less
SELECT ProductID, ProductName, UnitPrice
FROM northwind.Products
WHERE UnitPrice <= 7.50;

-- 5. Products with at least 100 units on hand, highest price first
SELECT ProductID, ProductName, UnitPrice, UnitsInStock
FROM northwind.Products
WHERE UnitsInStock >= 100
ORDER BY UnitPrice DESC;

-- 6. At least 100 units on hand, highest price first; ties by name ascending
SELECT ProductID, ProductName, UnitPrice, UnitsInStock
FROM northwind.Products
WHERE UnitsInStock >= 100
ORDER BY UnitPrice DESC, ProductName ASC;

-- 7. No units on hand, but 1 or more on backorder, ordered by name
SELECT ProductID, ProductName, UnitsInStock, UnitsOnOrder
FROM northwind.Products
WHERE UnitsInStock = 0 AND UnitsOnOrder >= 1
ORDER BY ProductName;

-- 8. The table holding the categories is Categories.

-- 9. All columns and rows of the categories table
SELECT *
FROM northwind.Categories;
-- Seafood has CategoryID 8.

-- 10. Products table identifies category via the CategoryID column.
-- All seafood products:
SELECT ProductID, ProductName, UnitPrice, CategoryID
FROM northwind.Products
WHERE CategoryID = 8;

-- 11. First and last names of all employees
SELECT FirstName, LastName
FROM northwind.Employees;

-- 12. Employees with "manager" in their titles
SELECT FirstName, LastName, Title
FROM northwind.Employees
WHERE Title LIKE '%manager%';

-- 13. Distinct employee job titles
SELECT DISTINCT Title
FROM northwind.Employees;

-- 14. Employees with salaries between 2000 and 2500
SELECT FirstName, LastName, Salary
FROM northwind.Employees
WHERE Salary BETWEEN 2000 AND 2500;

-- 15. All information about all suppliers
SELECT *
FROM northwind.Suppliers;

-- 16. Products supplied by Tokyo Traders
-- Products.SupplierID identifies the supplier.
-- Tokyo Traders has SupplierID 4.
SELECT *
FROM northwind.Products
WHERE SupplierID = 4;

