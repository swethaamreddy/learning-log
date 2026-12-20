SELECT o.order_id, o.order_status, c.customer_state
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;

-- Orders with no review
SELECT COUNT(*)
FROM orders o
LEFT JOIN order_reviews r ON o.order_id = r.order_id
WHERE r.order_id IS  NULL;

SELECT 	
	COUNT(*) 
FROM orders o 
left JOIN customers c ON o.customer_id = c.customer_id;

SELECT 	
	c.customer_state,
	COUNT(*) AS total_orders
FROM orders o 
LEFT JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY total_orders
LIMIT 5;

SELECT COUNT(*)
FROM orders o
WHERE NOT EXISTS (
  SELECT 1 FROM order_reviews r WHERE r.order_id = o.order_id
);

SELECT 	
	c.customer_state,
	COUNT(*) AS total_orders
FROM orders o 
LEFT JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY total_orders DESC
LIMIT 5;

SELECT 
	COUNT(DISTINCT customer_id)
FROM customers;

SELECT order_id, COUNT(*) AS n_reviews
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;
SELECT 
	COUNT(DISTINCT customer_id)
FROM customers;

SELECT 
	COUNT(DISTINCT customer_unique_id)
FROM customers;
SELECT 	
	o.order_id,
	COUNT(*) AS total_orders
FROM orders o 
LEFT JOIN order_reviews r ON o.order_id = r.order_id
GROUP BY order_id
HAVING COUNT(*) > 0
ORDER BY total_orders DESC
LIMIT 5;

SELECT 	
	COUNT(*) 
FROM orders o 
LEFT JOIN customers c ON o.customer_id = c.customer_id; 

SELECT 	
	c.customer_state,
	COUNT(*) AS total_orders
FROM orders o 
LEFT JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY total_orders DESC
LIMIT 5;

SELECT 
	COUNT(DISTINCT customer_id)
FROM customers; 

SELECT 
	COUNT(DISTINCT customer_unique_id)
FROM customers;

SELECT COUNT(*)
FROM orders o
LEFT JOIN order_reviews r ON o.order_id = r.order_id
WHERE r.order_id IS NULL;


SELECT
	o.order_id,
	COUNT(*)
FROM orders o
LEFT JOIN order_reviews r ON o.order_id = r.order_id
WHERE r.order_id IS NOT NULL
GROUP BY r.order_id
HAVING COUNT(*) > 1; - 547 rows returned 

SELECT COUNT(*)
FROM orders o
LEFT JOIN order_items i ON o.order_id = i.order_id; 

SELECT COUNT(*)
FROM orders o
LEFT JOIN order_items i ON o.order_id = i.order_id
WHERE i.order_id IS NULL; 

SELECT order_id, COUNT(*) AS n_reviews
FROM order_reviews
GROUP BY order_id
HAVING COUNT(*) > 1;

SELECT 
	COUNT(*)
FROM orders o
JOIN order_reviews r ON o.order_id = r.order_id
JOIN order_items t ON o.order_id = t.order_id;


SELECT 
	ROUND(AVG(r.review_score),2) AS avg_score
FROM orders o
JOIN order_reviews r ON o.order_id = r.order_id;

SELECT 
	ROUND(100.0*SUM(CASE WHEN order_delivered_customer_date > order_estimated_delivery_date THEN 1 ELSE 0 END)/COUNT(*),2) AS late_share
FROM orders
WHERE order_status = 'delivered';

SELECT 
	ROUND(AVG(r.review_score),2) AS avg_score
FROM orders o
JOIN order_reviews r ON o.order_id = r.order_id;
--GROUP BY o.order_id;

SELECT 
	ROUND(AVG(review_score),2) AS avg_score
FROM order_reviews;

SELECT 
	ROUND(AVG(r.review_score),2) AS avg_score
FROM orders o 
JOIN order_items t ON o.order_id = t.order_id
JOIN order_reviews r ON o.order_id = r.order_id;

SELECT
	c.customer_state,
	ROUND(SUM(t.price + t.freight_value), 0) AS revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items t ON o.order_id = t.order_id
GROUP BY c.customer_state
ORDER BY revenue DESC
LIMIT 5;

SELECT CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date
            THEN 'late' ELSE 'on time' END AS delivery,
       COUNT(*) AS reviews,
       ROUND(AVG(r.review_score), 2) AS avg_score
FROM orders o
JOIN order_reviews r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY delivery;

SELECT COUNT(*) FROM (
  SELECT customer_unique_id
  FROM customers
  GROUP BY customer_unique_id
  HAVING COUNT(*) > 1
);
SELECT
	c.customer_state,
	ROUND(SUM(t.price + t.freight_value), 0) AS revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items t ON o.order_id = t.order_id
GROUP BY c.customer_state
ORDER BY revenue DESC
LIMIT 5;

SELECT
	ROUND(AVG(CASE WHEN order_delivered_customer_date <= order_estimated_delivery_date THEN review_score END),2) AS ontime_late,
	ROUND(AVG(CASE WHEN order_delivered_customer_date > order_estimated_delivery_date THEN review_score END),2) AS avg_late
FROM orders o 
JOIN order_reviews r ON o.order_id = r.order_id ;

SELECT
	c.customer_state,
	ROUND(SUM(t.price + t.freight_value), 0) AS revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items t ON o.order_id = t.order_id
GROUP BY c.customer_state
ORDER BY revenue DESC
LIMIT 5;
SELECT CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date
            THEN 'late' ELSE 'on time' END AS delivery,
       COUNT(*) AS reviews,
       ROUND(AVG(r.review_score), 2) AS avg_score
FROM orders o
JOIN order_reviews r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY delivery;

SELECT
	c.customer_state,
	(t.price + t.freight_value) AS revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items t ON o.order_id = t.order_id
GROUP BY c.customer_state
ORDER BY revenue DESC
LIMIT 5;


SELECT 
	ROUND(AVG(r.review_score),2) AS avg_score
FROM orders o
JOIN order_reviews r ON o.order_id = r.order_id;
--GROUP BY o.order_id;

SELECT 
	ROUND(AVG(review_score),2) AS avg_score
FROM order_reviews;

SELECT 
	ROUND(AVG(r.review_score),2) AS avg_score
FROM orders o 
JOIN order_items t ON o.order_id = t.order_id
JOIN order_reviews r ON o.order_id = r.order_id;


SELECT COUNT(*) FROM products WHERE product_category_name IS NULL;

SELECT COUNT(*)
FROM order_items i
JOIN products p ON i.product_id = p.product_id
WHERE p.product_category_name IS NULL OR p.product_category_name = '';

SELECT ROUND(SUM(i.price), 0)
FROM order_items i
JOIN products p ON i.product_id = p.product_id
WHERE p.product_category_name IS NULL;

SELECT 
	COUNT(*)
FROM order_items o 
LEFT JOIN products p ON o.product_id = p.product_id;

SELECT
	s.seller_state,
	ROUND(SUM(o.price + o.freight_value),0) AS revenue
FROM order_items o 
JOIN sellers s ON o.seller_id = s.seller_id
GROUP BY s.seller_state
ORDER BY revenue DESC
LIMIT 5;

SELECT 
	c.customer_state,
	ROUND(100.0*SUM(CASE WHEN order_delivered_customer_date > order_estimated_delivery_date THEN 1 ELSE 0 END)/COUNT(*),2) AS late_share
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
HAVING COUNT(*) >= 1000
ORDER BY late_share DESC;

SELECT 
	COUNT(*) AS total_cnt
FROM order_items o 
JOIN orders r ON o.order_id = r.order_id
JOIN sellers s ON o.seller_id = s.seller_id
JOIN customers c ON r.customer_id = c.customer_id; 


--SELECT COUNT(*) FROM products WHERE product_category_name IS NULL;  -- probably 0
SELECT COUNT(*) FROM products WHERE product_category_name = '';     -- probably a few hundred

-- 1. Is the table complete? (Standard file: 32,951 rows)
SELECT COUNT(*) FROM products;

-- 2. What do the category values actually look like? Check the top and bottom for odd values
SELECT product_category_name, COUNT(*) AS n
FROM products
GROUP BY product_category_name
ORDER BY n DESC;

-- 3. Blanks made of spaces?
SELECT COUNT(*) FROM products
WHERE TRIM(product_category_name) = '' OR product_category_name IS NULL;


--FROM sellers s1
--JOIN sellers s2 ON s1.seller_zip_code_prefix = s2.seller_zip_code_prefix AND s1.seller_id < s2.seller_id

SELECT COALESCE(t.product_category_name_english, t.product_category_name, 'unknown') AS category,
       ROUND(SUM(i.price), 0) AS revenue
FROM order_items i
JOIN products p              ON i.product_id = p.product_id
LEFT JOIN product_category t ON p.product_category_name = t.product_category_name
GROUP BY category
ORDER BY revenue DESC
LIMIT 10;

SELECT 
	ROUND(100.0*COUNT(CASE WHEN s.seller_zip_code_prefix <> c.customer_zip_code_prefix THEN 1 END)/COUNT(*),2) AS order_share 
FROM order_items o 
JOIN orders r ON o.order_id = r.order_id
JOIN sellers s ON o.seller_id = s.seller_id
JOIN customers c ON r.customer_id = c.customer_id;
--GROUP BY c.customer_state
--ORDER BY order_share DESC;
SELECT 
	COUNT(*) AS total_pairs
FROM sellers s1
JOIN sellers s2 ON s1.seller_zip_code_prefix = s2.seller_zip_code_prefix
              AND s1.seller_id < s2.seller_id;

SELECT CASE WHEN s.seller_state = c.customer_state
            THEN 'same state' ELSE 'cross state' END AS route,
       COUNT(*) AS items,
       ROUND(100.0 * SUM(CASE WHEN r.order_delivered_customer_date > r.order_estimated_delivery_date
                              THEN 1 ELSE 0 END) / COUNT(*), 1) AS late_pct
FROM order_items o
JOIN orders r    ON o.order_id = r.order_id
JOIN sellers s   ON o.seller_id = s.seller_id
JOIN customers c ON r.customer_id = c.customer_id
WHERE r.order_status = 'delivered'
GROUP BY route;

SELECT 
	COUNT(*)
FROM order_items i
LEFT JOIN products p              ON i.product_id = p.product_id
LEFT JOIN product_category t ON p.product_category_name = t.product_category_name
WHERE P.product_category_name IS NULL;
--GROUP BY category
--ORDER BY revenue DESC
--LIMIT 10;

SELECT CASE WHEN s.seller_state = c.customer_state
            THEN 'same state' ELSE 'cross state' END AS route,
       COUNT(*) AS items,
       ROUND(100.0 * SUM(CASE WHEN r.order_delivered_customer_date > r.order_estimated_delivery_date
                              THEN 1 ELSE 0 END) / COUNT(*), 1) AS late_pct
FROM order_items o
JOIN orders r    ON o.order_id = r.order_id
JOIN sellers s   ON o.seller_id = s.seller_id
JOIN customers c ON r.customer_id = c.customer_id
WHERE r.order_status = 'delivered'
GROUP BY route;


SELECT AVG(order_total)
  FROM (
    SELECT order_id, SUM(price + freight_value) AS order_total
    FROM order_items
    GROUP BY order_id
  );

SELECT COUNT(*) AS orders_above_avg
FROM (
  SELECT order_id, SUM(price + freight_value) AS order_total
  FROM order_items
  GROUP BY order_id
)
WHERE order_total > (
  SELECT AVG(order_total)
  FROM (
    SELECT order_id, SUM(price + freight_value) AS order_total
    FROM order_items
    GROUP BY order_id
  )
);


SELECT CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date
            THEN 'late' ELSE 'on time' END AS delivery,
       COUNT(*) AS reviews,
       ROUND(AVG(r.review_score), 2) AS avg_score
FROM orders o
JOIN order_reviews r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY delivery;	

SELECT COUNT(*)
FROM orders
WHERE customer_id IN (SELECT customer_id FROM customers WHERE customer_state = 'CE');

SELECT 
	COUNT(*) 
FROM customers
 ROUND(100.0 * SUM(CASE WHEN r.order_delivered_customer_date > r.order_estimated_delivery_date
                              THEN 1 ELSE 0 END) / COUNT(*), 1) AS late_pct
							  
SELECT 
	AVG(late_rate)
FROM(
	SELECT c.customer_state, ROUND(100.0 * SUM(CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date
                              THEN 1 ELSE 0 END) / COUNT(*), 3) AS late_rate
	FROM orders o 
	JOIN customers c ON o.customer_id = c.customer_id
	GROUP BY c.customer_state
);


SELECT COUNT(*)
FROM products p
WHERE NOT EXISTS (
    SELECT 1 
    FROM order_items o 
    WHERE p.product_id = o.product_id
);

							  
SELECT c.customer_state, ROUND(100.0 * SUM(CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date
                              THEN 1 ELSE 0 END) / COUNT(*)) AS late_rate, 10.18 as nat_rate
	
FROM orders o 
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_state;


SELECT COUNT(*) AS orders_above_avg
FROM (
  SELECT order_id, SUM(price + freight_value) AS order_total
  FROM order_items o
  JOIN order_reviews r ON 
  GROUP BY order_id
)
WHERE order_total > (
  SELECT AVG(order_total)
  FROM (
    SELECT order_id, SUM(price + freight_value) AS order_total
    FROM order_items
    GROUP BY order_id
  )
);
SELECT 
	order_id, total_value
FROM 
(SELECT order_id, SUM(price+freight_value) AS total_value 
FROM order_items o
JOIN 
GROUP BY order_id)
WHERE total_value >
(SELECT AVG(total_value)
FROM 
(SELECT order_id, SUM(price+freight_value) AS total_value 
FROM order_items 
GROUP BY order_id)
)
ORDER BY total_value DESC;
 SELECT 
	COUNT(*) AS total
FROM order_items o 
LEFT JOIN order_reviews r ON o.order_id = r.order_id
GROUP BY o.order_id;

SELECT 
	COUNT(*) AS total
FROM order_items o 
LEFT JOIN order_reviews r ON o.order_id = r.order_id
GROUP BY o.order_id
HAVING COUNT(*) > 1;

SELECT CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date
            THEN 'late' ELSE 'on time' END AS delivery,
       COUNT(*) AS reviews,
       ROUND(AVG(r.review_score), 2) AS avg_score
FROM orders o
JOIN order_reviews r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY delivery;	

SELECT CASE WHEN t.order_total > (SELECT AVG(order_total)
                                  FROM (SELECT order_id, SUM(price + freight_value) AS order_total
                                        FROM order_items GROUP BY order_id))
            THEN 'above average' ELSE 'at or below average' END AS order_size,
       COUNT(DISTINCT t.order_id) AS orders,
       COUNT(r.review_score) AS reviews,
       ROUND(AVG(r.review_score), 2) AS avg_score
FROM (SELECT order_id, SUM(price + freight_value) AS order_total
      FROM order_items
      GROUP BY order_id) t
LEFT JOIN order_reviews r ON t.order_id = r.order_id
GROUP BY order_size;


SELECT COUNT(*) AS orders_above_avg
FROM (
  SELECT order_id, SUM(price + freight_value) AS order_total
  FROM order_items
  GROUP BY order_id
)
WHERE order_total > (
  SELECT AVG(order_total)
  FROM (
    SELECT order_id, SUM(price + freight_value) AS order_total
    FROM order_items
    GROUP BY order_id
  )
);
