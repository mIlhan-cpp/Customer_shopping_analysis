select * from customer limit 20
--total revenue comparison between male and female
select gender,SUM(purchase_amount) from customer as revenue 
group by gender

--customer using discount and still buying more than avg
select customer_id,purchase_amount from customer
where discount_applied='Yes' and (select avg(purchase_amount) from customer)<purchase_amount


--top 5 products with highest avg review rating
select item_purchased,round(avg(review_rating::numeric),2) from customer
group by item_purchased
order by avg(review_rating) desc limit 5


--comparing avg purchase amount between standard anbd express shipping
select round(avg(purchase_amount),2),shipping_type from customer
where shipping_type in ('Express','Standard')
group by shipping_type

--do subscribed customers spend more 
select round(avg(purchase_amount),2) as avg_purchase,count(customer_id) as total_customer
,sum(purchase_amount) as total_purchase,subscription_status from customer
group by subscription_status 

--top 5 prodcuts having highest percentage of purchases with dicscounts applied
select item_purchased, 
round(sum(100 * case when discount_applied='Yes' then 1 else 0 end)/count(*),2) as discount_rate
from customer
group by item_purchased 
order by discount_Rate desc limit 5

--segment into new ,returning and loyal based on their prev purchase
with customer_type as (
select customer_id,previous_purchases ,
case
	when previous_purchases=1 or previous_purchases=0 then 'New'
	when previous_purchases between 2 and 10 then 'Loyal'
	else 'Returning'
	end as cust_segment
from customer)

select cust_segment, count(*) as "no_of_cust" from customer_type
group by cust_segment

--top 3 most purchased product in each category
with prod_cat as (
select category,item_purchased,
count(customer_id) as total_order ,
row_number() over(partition by category order by count(customer_id) Desc) as item_rank
from customer
group by category,item_purchased)

select category,item_rank,item_purchased,total_order from prod_cat
where item_rank<=3

--customer who are frequent buyer and not subscribed
select subscription_status,count(customer_id) as repeat_buyer from customer
where previous_purchases>5
group by subscription_status


--revenue contri of each age group
select age_group,sum(purchase_amount) as total_revenue
from customer
group by age_group
order by total_revenue desc