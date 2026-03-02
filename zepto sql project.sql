select  count(*) from zepto;

-- sample data
select * from zepto
limit 10;

-- finding null values
select * from zepto
where name is null 
or
Category is null 
or 
mrp is null
or
discountPercent is null
or
discountedSellingPrice is null
or
weightInGms is null
or
outOfStock is null
or
quantity is null; 

-- different product category
select distinct category
from zepto
order by Category;

-- product in stock and out of stock
select outOfStock, count(name)
from zepto
group by outOfStock;

-- product names present multiple times
select name, count(name) as duplicateName
from zepto
group by name
having count(name)> 1
order by count(name) desc;

-- data cleaning
-- product with price = 0
select * from zepto
where mrp= 0 or discountedSellingPrice= 0;

delete from zepto 
where mrp= 0;

-- convert paise to rupees
update zepto 
set mrp = mrp/100.0,
discountedSellingPrice = discountedSellingPrice/100.0;

select mrp, discountedSellingPrice from zepto;

-- 10 best-value products based on the discount percentage
select distinct name, mrp, discountPercent
from zepto
order by discountPercent desc
limit 10;

-- products with high MRP but out of stock
select distinct name, mrp
from zepto
where outOfStock = true and mrp>300
order by mrp desc; 

-- calculate esstimated revenue for each category
select category,
sum(discountedSellingPrice + availableQuantity) as total_revenue
from zepto
group by Category
order by total_revenue;

-- products with mrp greater than 500 and discount is less than 10%
select distinct name, mrp, discountPercent
from zepto
where mrp>500 and discountPercent<10
order by mrp, discountPercent desc;

-- identify top 5 categories offering the highest discount percentage
select category,
round(avg(discountPercent),2) as avg_discount
from zepto
group by category
order by avg_discount desc 
limit 5;

-- group the products into categories like low, medium,bulk
select distinct name, weightInGms,
case when weightInGms < 1000 then 'Low'
 when weightInGms < 5000 then 'Medium'
 else 'Bulk'
 end as weight_category
from zepto;

-- total inventory weight per category
select category,
sum(weightInGms * availableQuantity) as total_weight
from zepto
group by category
order by total_weight; 