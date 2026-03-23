create database adventure_works;
use adventure_works;

select * from sales;
select * from dimcustomer;
select * from dimsalesterritory;

describe sales;

select * from dimcustomer where yearlyincome>80000 and englishoccupation="professional";


#--- total sales

select
concat(round(sum(salesamount)/1000000,1),'M') as totalsales
from sales;

#---- yearwise sales
SELECT 
    YEAR AS sale_year,
  concat (round( SUM(SalesAmount)/1000000,1),'M')AS total_sale
FROM sales
GROUP BY YEAR
ORDER BY sale_year;

#--- Total profit

select
concat(round(sum(profit)/1000000,1),'M') as totalprofit
from sales;

#--- yearwise total profit

SELECT 
    YEAR AS sale_year,
  concat (round( SUM(profit)/1000000,1),'M')AS total_profit
FROM sales
GROUP BY YEAR
ORDER BY sale_year;


#--- Total productioncost
select 
   concat(ROUND( SUM(productioncost)/1000000,1),'M') AS total_production_cost
FROM sales;

#--- Quarterwise sales
SELECT distinct
quarter,
concat(round(sum(salesamount)/1000000,1),'M')AS total_sale
from sales
Group by quarter
Order by quarter;


#--- monthwise sales

SELECT 
Monthfullname,
    concat(ROUND(SUM(SalesAmount)/1000000,1),'M') AS total_sale
FROM sales
GROUP BY  Monthfullname
ORDER BY monthfullname;

#--- Top 10 Salesterritorykey

select  distinct
   customerkey,count(salesterritorykey) as salesterritorycount
from sales 
group by
customerkey
having count(salesterritorykey)>10
order by salesterritorycount desc
limit 10;

# top 5 customer key by sales

select CustomerKey,
CONCAT(
round(sum(duedatekey)/1000000.0,1),'M') as totalsales
from sales
group by CustomerKey
order by totalsales desc
limit 5;


#-- regionwise sales


select d.SalesTerritoryGroup as region,
CONCAT(
round(sum(duedatekey)/1000000.0,2),'M')  as totalsales
from dimsalesterritory d
left join sales s
on s.SalesTerritoryKey=d.SalesTerritorykey
where d.SalesTerritorykey is not null
group by d.SalesTerritoryGroup
order by totalsales desc;

#--- productcategorywise sales

select 
pc.englishproductcategoryname as productcategory,
CONCAT(
round(sum(duedatekey)/1000000.0,2),'M') as totalsales
from sales s
join dimproduct dp
on s.ProductKey=dp.ProductKey
join dimprodsubcategory psc
on dp.ProductSubcategoryKey=psc.ProductSubcategoryKey
join dimproductcategory pc
on psc.ProductCategoryKey=pc.ProductCategoryKey
group by pc.EnglishProductCategoryName;



SELECT distinct
    'Customer Full Name',
    SUM(SalesAmount) AS TotalSales
FROM sales
GROUP BY 'Customer Full Name'
ORDER BY TotalSales DESC;






