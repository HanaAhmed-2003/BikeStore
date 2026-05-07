Create Database NTI_Final_project_sql

Use NTI_Final_project_sql


Select * From production.brands
Select * From production.categories
Select * From production.products
Select * From production.stocks
Select * From sales.customers
Select * From sales.order_items
Select * From sales.orders
Select * From sales.staffs
Select * From sales.stores

--1) Which bike is most expensive? What could be the motive behind pricing this bike at the high price?
-- product_name,product_id>>from production.products
Select top 1 p.product_id,p.product_name,MAX(list_price) Max_price
From production.products p
Group By p.product_id,p.product_name
Order By MAX(list_price) DESC
-->the reason behind the pricing could be the brand name of the bike or how modern it is or its usability or high review rates

--2) How many total customers does BikeStore have? Would you consider 
--     people with order status 3 as customers substantiate your answer? 
--count customers>> from customers
Select COUNT(Distinct c.customer_id) #customers
From sales.customers c
-->A customer is anyone who registered or placed an order even if rejected


--3) How many stores does BikeStore have? 
Select COUNT(Distinct s.store_id) #stores
From sales.stores s

--4) What is the total price spent per order?
--Hint: total price = [list_price] *[quantity]*(1-[discount]) 
Select oi.order_id, SUM(oi.list_price*oi.quantity*(1-oi.discount)) totalPrice
From sales.order_items oi
Group By oi.order_id

--5) What’s the sales/revenue per store? 
--Hint: Sales revenue = ([list_price] *[quantity]*(1-[discount])) 
Select s.store_id,s.store_name,SUM(oi.list_price*oi.quantity*(1-oi.discount)) SalesRevenue
From sales.order_items oi 
JOIN sales.orders o
ON o.order_id = oi.order_id
JOIN sales.stores s
ON o.store_id=s.store_id
Where o.order_status = 4
Group By s.store_id,s.store_name

--6)  Which category is most sold? 
--category_id,quantity >>from production.products and sales.orderitems
Select top 1 c.category_id,c.category_name, SUM(oi.quantity) TotalQuantitySold
From production.categories c 
Join production.products p
ON p.category_id=c.category_id
JOIN sales.order_items oi
ON p.product_id = oi.product_id
Group By c.category_id,c.category_name
Order By SUM(oi.quantity) DESC

--7) Which category rejected more orders? 
--orderstates is 3
Select top 1 c.category_id,c.category_name,COUNT(o.order_status) #rejections
From production.categories c 
Join production.products p
ON p.category_id=c.category_id
JOIN sales.order_items oi
ON p.product_id = oi.product_id
JOIN sales.orders o
ON o.order_id = oi.order_id
Where o.order_status = 3
Group By c.category_id,c.category_name
Order By COUNT(o.order_status) DESC

--8) Which bike is the least sold? 
Select top 1 c.category_id,c.category_name,p.product_name, SUM(oi.quantity) TotalQuantitySold
From production.categories c 
Join production.products p
ON p.category_id=c.category_id
JOIN sales.order_items oi
ON p.product_id = oi.product_id
Group By c.category_id,c.category_name,p.product_name
Order By SUM(oi.quantity)

--9) What’s the full name of a customer with ID 259? 
Select CONCAT(c.first_name,' ',c.last_name) FullName,c.customer_id
From sales.customers c
Where c.customer_id = 259


--10) What did the customer on question 9 buy and when? What’s the status of this order? 
Select CONCAT(c.first_name,' ',c.last_name) FullName,c.customer_id,o.order_id,o.order_status,o.order_date,p.product_name,
oi.quantity,oi.list_price,oi.discount
From sales.customers c 
JOIN sales.orders o
ON c.customer_id = o.customer_id
JOIN sales.order_items oi
ON o.order_id = oi.order_id
JOIN production.products p
ON oi.product_id = p.product_id
Where c.customer_id = 259


--11) Which staff processed the order of customer 259? And from which store? 
Select CONCAT(c.first_name,' ',c.last_name) FullName,c.customer_id,o.order_id,o.order_status,o.order_date,s.staff_id,
CONCAT(s.first_name,' ',s.last_name) StaffFullName,s.store_id,st.store_name
From sales.customers c 
JOIN sales.orders o
ON c.customer_id = o.customer_id
JOIN sales.staffs s
ON o.staff_id=s.staff_id
JOIN sales.stores st 
ON o.store_id = st.store_id
Where c.customer_id = 259


--12) How many staff does BikeStore have? Who seems to be the lead Staff at BikeStore? 
Select COUNT(s.staff_id) #staff
From sales.staffs s
--> the lead seems to be Fabiola Jackson staff_id is 1 bec she doesnt have a manager



--13) Which brand is the most liked? 
Select top 1 b.brand_id,b.brand_name ,SUM(oi.quantity) TotalQuantitySold
From production.brands b
Join production.products p
ON p.brand_id=b.brand_id
JOIN sales.order_items oi
ON p.product_id = oi.product_id
Group By b.brand_id,b.brand_name
Order By SUM(oi.quantity) DESC



--14) How many categories does BikeStore have, and which one is the least liked?
Select COUNT(c.category_id) #categories
From production.categories c
--> Children Bicycles id is 1 is the least in quantities

--15)  Which store still have more products of the most liked brand? 
Select top 1 s.store_id,s.store_name, SUM(st.quantity) totalQuantity
From sales.stores s
JOIN production.stocks st
ON s.store_id = st.store_id
JOIN production.products p
ON p.product_id = st.product_id
Where p.brand_id = 1
Group By s.store_id,s.store_name
Order By SUM(st.quantity) DESC

--16) Which state is doing better in terms of sales? 
Select top 1 s.state,SUM(oi.list_price * oi.quantity * (1 - oi.discount)) sumofsales
From sales.stores s
JOIN sales.orders o
ON o.store_id = s.store_id
Join sales.order_items oi
ON o.order_id = oi.order_id
Group By s.state
Order By sumofsales DESC


Select * From sales.order_items oi
Where oi.product_id = 259

--17) What’s the discounted price of product id 259? 
Select top 1 oi.product_id,(oi.list_price*(1-oi.discount)) as discountedprice
From sales.order_items oi
Where oi.product_id = 259


--18)  What’s the product name, quantity, price, category, model year and brand name of product number 44?
Select p.product_name,p.list_price,p.category_id,c.category_name,p.brand_id,b.brand_name,p.model_year,SUM(oi.quantity) totalquantity
From production.products p
Join production.categories c
ON p.category_id=c.category_id
Join production.brands b
ON p.brand_id = b.brand_id
Join sales.order_items oi
ON p.product_id = oi.product_id
Where p.product_id = 44
Group By p.product_name,p.list_price,p.category_id,c.category_name,p.brand_id,b.brand_name,p.model_year

--19) What’s the zip code of CA? 
Select s.zip_code,s.state
From sales.stores s
Where s.state = 'CA' 

--20) How many states does BikeStore operate in?
Select COUNT(DISTINCTs.state) #states
From sales.stores s

Select *
From sales.orders o
Where o.shipped_date >= DATEADD(MONTH, -8, GETDATE())
SELECT MAX(shipped_date) FROM sales.orders
--21) How many bikes under the children category were sold in the last 8 months?
Select SUM(oi.quantity) totalbikessold
From sales.orders o
Join sales.order_items oi
ON o.order_id = oi.order_id
Join production.products p
ON p.product_id = oi.product_id
Join production.categories c
ON p.category_id = c.category_id
Where c.category_name = 'Children Bicycles' AND o.order_date >= (
      SELECT DATEADD(MONTH, -8, MAX(order_date)) 
      FROM sales.orders
  )

--22) What’s the shipped date for the order from customer 523 
Select o.shipped_date,o.customer_id
From sales.orders o
Where o.customer_id = 523

--23) How many orders are still pending? orderstatus is 1
Select COUNT(o.order_status) #orderstatus
From sales.orders o
Where o.order_status = 1

--24) What’s the names of category and brand does "Electra white water 3i - 2018" fall under?
Select DISTINCT p.product_name,c.category_id,c.category_name,b.brand_id,b.brand_name
From production.products p
Join production.categories c
ON p.category_id=c.category_id
Join production.brands b
ON p.brand_id = b.brand_id
Join sales.order_items oi
ON p.product_id = oi.product_id
Where p.product_name = 'Electra white water 3i - 2018'

