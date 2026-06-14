--select * 
--From KCC.dbo.Customers 
--where State NOT  IN('WA', 'NY', 'UT')
--select *
--from KCC.dbo.Customers
--where CustomerName = 'Tres Delicious' AND (Country = 'United States'
--OR Country = 'France')
--select *
--from KCC.dbo.Customers
--where CustomerName Not Like 'A%' AND (Country = 'United States'
--OR Country = 'France')
--SELECT TOP (1000) [OrderID]
--      ,[OrderDate]
--      ,[CustomerID]
--      ,[OrderTotal]
--  FROM [KCC].[dbo].[Orders]
--  where OrderTotal between 1000 and 2000

  --SELECT TOP (1000) [OrderID]
  --    ,[OrderDate]
  --    ,[CustomerID]
  --    ,[OrderTotal]
  --FROM [KCC].[dbo].[Orders]


 -- select OrderID, 
 -- OrderDate, 
 -- OrderTotal, 
 -- CustomerName,
 -- Phone, 
 -- c.CustomerID
 -- From dbo.Orders o
 --left outer join dbo.Customers c on o.CustomerID = c.CustomerID
 --Order by OrderTotal desc

 --select SUM(OrderTotal) from dbo.Orders
 --where OrderDate >= '2/18/2022'
 --group by CustomerID

SELECT        Customers.CustomerName AS [Customer Name], SUM(Orders.OrderTotal) AS Expr1
FROM            Customers INNER JOIN
                         Orders ON Customers.CustomerID = Orders.CustomerID
WHERE        (Orders.OrderDate >= CONVERT(DATETIME, '2022-02-18 00:00:00', 102))
GROUP BY Customers.CustomerName