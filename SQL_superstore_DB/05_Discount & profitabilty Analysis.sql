# Discount and profitability analysis
# Are discounts helping the business or hurting it? 
 

# Looking for overall discount behaviour

SELECT 
    ROUND(AVG(discount), 2) AS avg_discount,
    MIN(discount) AS min_discount,
    MAX(discount) AS max_discount
FROM orders;

# Sales and profit by discount level 

SELECT 
    discount,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM orders
GROUP BY discount 
ORDER BY discount;

# Profit margin by discount level 

SELECT 
    discount,
    ROUND(SUM(profit) / SUM(sales) * 100, 2) AS profit_margin_percentage
FROM orders 
GROUP BY discount 
ORDER BY discount;


# Discount bucket :
-- We are checking how discounts affect sales and profit
-- Profitability by discount bucket
-- order_line_count means -> How many items were sold with this level of discount 

SELECT 
    CASE
        WHEN discount = 0 THEN 'No Discount'
        WHEN discount <= 0.2 THEN 'Low (0-20%)'
        WHEN disCount <= 0.4 THEN  'Medium (21 - 40%)'
        ELSE 'High (40%)'
    END AS discount_bucket,
    COUNT(*) AS order_line_count,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM orders
GROUP BY discount_bucket
ORDER BY total_sales DESC;

/*
   Explaination :- 

  -> As discount increases, profit sharply decreases and eventually turns negative.

So:

  -> Discounts help sales only up to a point
  -> Beyond that point, they destroy profitability

*/


# Category-wise discount impact 

SELECT 
    p.category,
    ROUND(AVG(o.discount), 2) AS avg_discount,
    ROUND(SUM(o.sales), 2) AS total_sales,
    ROUND(SUM(o.profit), 2) AS total_profit
FROM orders o  
JOIN products p 
ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY avg_discount DESC;

# Sub-category with negative profit
SELECT 
    p.sub_category,
    ROUND(SUM(o.sales), 2) AS total_sales,
    ROUND(SUM(o.profit), 2) AS total_profit
FROM orders o  
JOIN products p 
ON o.product_id = p.product_id 
GROUP BY p.sub_category
HAVING total_profit < 0
ORDER BY total_profit;

-- In this we can see that Tables as a sub-category gives the negative total_profit,among all the sub categories

# Top 5 High Discount but low profit products

SELECT 
    p.product_name,
    ROUND(AVG(o.discount), 2) AS avg_discount,
    ROUND(SUM(o.sales), 2) AS total_sales,
    ROUND(SUM(o.profit), 2) AS total_profit
FROM orders o 
JOIN products p 
ON o.product_id = p.product_id
GROUP BY p.product_name
HAVING avg_discount >= 0.3
    AND total_profit < 0
ORDER BY avg_discount DESC
LIMIT 5;

# Discount vs volume trade_off

SELECT 
    discount,
    SUM(quantity) AS total_quantity_sold
FROM orders
GROUP BY Discount
ORDER BY Discount;


/*
    “I analyzed discounting strategies using SQL 
    and found that higher discounts increased sales volume but 
    significantly reduced profit margins,
    especially in certain categories and sub-categories.”


*/












