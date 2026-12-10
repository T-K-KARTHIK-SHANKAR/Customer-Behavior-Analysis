SELECT * FROM customer LIMIT 20;

# total revenue gained (male vs female)
SELECT gender,SUM(purchase_amount) AS revenue
FROM customer
GROUP BY gender;

-- customer who availed discount but spent > average amount
SELECT customer_id,purchase_amount
FROM customer 
WHERE discount_applied='Yes' AND purchase_amount>(SELECT AVG(purchase_amount) FROM customer);

-- top 5 products with highest average review rating
SELECT item_purchased,ROUND(AVG(review_rating::numeric),2)
FROM customer
GROUP BY item_purchased
ORDER BY AVG(review_rating) DESC
LIMIT 5;

-- AVerage standard amounts between standard and express shippings
SELECT shipping_type,ROUND(AVG(purchase_amount),2)
FROM customer
WHERE shipping_type IN ('Standard','Express')
GROUP BY shipping_type;

--Do subscribed customers spend more, compare average and total revenue between subscibers and non-subscribers
SELECT subscription_status,COUNT(customer_id) AS total_custpmers,ROUND(SUM(purchase_amount),2) AS avg_spend,AVG(purchase_amount) AS total_revenue
FROM customer
GROUP BY subscription_status
ORDER BY avg_spend,total_revenue;

 -- which products have highest percentage of purchases with discounts applied
SELECT item_purchased,ROUND(100*SUM(CASE WHEN discount_applied='Yes' THEN 1 ELSE 0 END)/COUNT(*),2) AS discount_purchases
FROM customer
GROUP BY item_purchased
ORDER BY discount_purchases DESC
LIMIT 5;
--Loyalty levels of customers
WITH customer_type AS (
SELECT customer_id,previous_purchases,
CASE 
    WHEN previous_purchases=1 THEN 'New'
	WHEN previous_purchases between 2 AND 10 THEN 'Returning'
	ELSE 'Loyal'
	END AS customer_segment
FROM customer
)

SELECT customer_segment,COUNT(*) AS "Number of Customers"
FROM customer_type
GROUP BY customer_segment;

-- 3 most purchased products within each category
WITH item_counts AS 
(
SELECT category,item_purchased,COUNT(customer_id) AS total_orders,ROW_NUMBER() OVER(PARTITION BY category order by COUNT(customer_id) DESC) as item_rank
FROM customer
GROUP BY category,item_purchased
)

SELECT item_rank,category,item_purchased,total_orders
FROM item_counts
WHERE item_rank<=3;

--Are customers who are repeat buyers (>5 prev purchases) also likely to subscribe
SELECT subscription_status,COUNT(customer_id) AS repeat_buyers
FROM customer
WHERE previous_purchases>5
GROUP BY subscription_status;

--Revenue contribution of each age group
SELECT age_group,SUM(purchase_amount) AS total_revenue
FROM customer
GROUP BY age_group
ORDER BY total_revenue DESC;





