-- 1. Total Revenue
select sum(total_price) as Total_revenue
from pizza_sales

-- 2. Average Order value
select 
sum(total_price) / count(distinct order_id) as Average_Order_Value
from pizza_sales

-- 3. Total Pizzas Sold
select sum(quantity) as Total_Pizzas_sold
from pizza_sales

-- 4. Total Orders
select count(distinct order_id) as Total_orders
from pizza_sales

-- 5. Average Pizzas per order
select 
Round(try_cast(sum(quantity) as Decimal(10,2)) / 
try_cast(count(distinct order_id) as Decimal(10,2)),2) as  Avg_Pizzas_per_order
from pizza_sales

-- 6. Hourly Trend for Total Pizzas Sold
select datepart(Hour, order_time) as _hours,
sum(quantity) as Total_Pizzas_sold
from pizza_sales
group by datepart(Hour, order_time)
Order by _hours

-- 7. Weekly Trend for Total Orders:
select datepart(ISO_WEEK,order_date) as weekdays,
year(order_date) as years,
count(distinct order_id) as orders
from pizza_sales
group by datepart(ISO_WEEK,order_date), year(order_date)
order by weekdays, years

-- 8. Percentage of Sales by Pizza Category
select pizza_category, round(sum(total_price) * 100.0 / 
(Select sum(total_price) from pizza_sales),3) as Sales_Percentage
from pizza_sales
group by pizza_category

-- 9. Percentage of Sales by Pizza Size
select pizza_size, round(sum(total_price) * 100.0 / 
(Select sum(total_price) from pizza_sales),3) as Sales_Percentage
from pizza_sales
group by pizza_size

-- 10 Total Pizzas Sold by Pizza Category
select pizza_category, sum(quantity) as qty_sold
from pizza_sales
group by pizza_category
order by qty_sold desc

-- 11. Top 5 Best Sellers by Revenue, Total Quantity and Total Orders
select Top 5 pizza_name, 
sum(total_price) as Revenue,
sum(quantity) as Total_qty,
count(distinct order_id) as Total_orders
from pizza_sales
Group by pizza_name
Order by Revenue desc, Total_qty desc, Total_orders Desc 

-- 12. Bottom 5 Best Sellers by Revenue, Total Quantity and Total Orders
select Top 5 pizza_name, 
sum(total_price) as Revenue,
sum(quantity) as Total_qty,
count(distinct order_id) as Total_orders
from pizza_sales
Group by pizza_name
Order by Revenue asc, Total_qty asc, Total_orders asc 