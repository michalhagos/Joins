/* 1. List the product id, product name, unit price and category name of all products.
Order by category name and within that, by product name. */
SELECT 
productID, 
ProductName,
unitPrice,
categoryName
FROM
Products
join Categories on (categories.categoryID = Products.categoryID)
ORDER BY 
categoryName, productName;

/* 2. List the product id, product name, unit price and supplier name of all products
that cost more than $75. Order by product name.*/
SELECT
productID, ProductName,
Unitprice, CompanyName
From
products p
Join Suppliers s on (s.supplierID = P.SupplierID)
where
unitprice > 75
order by
productname;



/* 3. List the product id, product name, unit price, category name, and supplier name
of every product. Order by product name. */
SELECT
productID, Productname, unitPrice, categoryName, companyName as Supplier 
from products p
Join Categories c on (c.categoryID = c.categoryID) 
join Suppliers s on (s.supplierID = p.supplierID)
ORDER by
productname;


/* 4. What is the product name(s) and categories of the most expensive products?
HINT: Find the max price in a subquery and then use that in your more complex
query that joins products with categories. */
SELECT
 Productname, unitPrice, categoryName
from products p
Join Categories c on (c.categoryID = p.categoryID)
where
unitprice =(Select 
max(unitprice)
from
products);

/* 5. List the order id, ship name, ship address, and shipping company name of every
order that shipped to Germany.*/
SELECT
orderID, ShipName, ShipAddress, shipcountry, companyname 
From 
orders o 
join shippers s on (s.shipperid = o.shipvia)
where
shipcountry = "germany";

/* 6. List the order id, order date, ship name, ship address of all orders that ordered
"Sasquatch Ale"?*/ 
SELECT 
o.orderID, orderdate, shipName, shipAddress, ProductName
from
orders o 
join `order details` od on (od.orderid = o.orderid)
join products p on (od.productid = p.productid)
where 
productname = 'sasquatch ale' 
