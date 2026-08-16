
//basic 

--Q1. Display all records from the Books table.
SELECT * FROM Books;

--Q2. Display only the Title, Author, and Price columns from the Books table.
Select title,author,price From Books;

--Q3. Find all unique genres available in the Books table.
SELECT DISTINCT Genre from Books;

--Q4. Find all books whose price is greater than 30.
SELECT title,price FROM Books
WHERE Price>30;

--Q5. Find all books whose price is between 20 and 40.
SELECT title,price FROM Books
WHERE Price BETWEEN 20 AND 40;

--Q6. Find all books whose stock is less than 20.
SELECT title FROM Books
WHERE Stock<20;

--Q7. Find all books published after the year 2000.
SELECT title FROM Books 
WHERE published_year>2000;

--Q8. Display all books ordered by price from highest to lowest.
SELECT Title,price 
FROM Books
order by price DESC ;


--Q9. Display all books ordered by stock from lowest to highest.
SELECT Title ,stock
FROM Books
order by stock ASC ;

--Q10. Find the most expensive book.
SELECT * FROM Books
order by Price DESC
LIMIT 1;

--Customers Table

--Q11. Display all records from the Customers table.
SELECT * FROM Customers;


--Q12. Display only the Name, City, and Country columns.
SELECT  name, city,contry FROM  Customers;

--Q13. Find all unique countries from the Customers table.
SELECT DISTINCT Contry FROM Customers;

--Q14. Find all customers who are from India.
SELECT * FROM Customers
WHERE Contry='India';

--Q15. Find all customers whose name starts with the letter A.
SELECT * FROM Customers 
WHERE Name like 'A%';

--Orders Table

--Q16. Display all records from the Orders table.
SELECT * FROM ORDERS;

--Q17. Find all orders where the quantity is greater than 1.
SELECT * FROM orders 
WHERE Quantity>1;

--Q18. Find all orders where the total amount is greater than 100.
SELECT * FROM orders 
WHERE Total_amount>100;

--Q19. Count the total number of orders.
SELECT COUNT(order_id) as total_order
FROM orders ;


--Q20. Calculate the total number of units sold.
SELECT SUM(quantity) as total_order
FROM orders ; check and give  next query que
-Q21.Find the total number of books available in the Books table.
SELECT COUNT(book_id) as total_books
FROM Books;

--Q22.Find the average price of all books.
SELECT AVG(Price) as average_price
FROM Books;
--Q23.Find the minimum price and maximum price of books.
SELECT MIN(Price) as Min_Price , MAX(Price) as MAX_Price
FROM Books;

--Q24.Find the total stock available across all books.
SELECT SUM(stock) AS Total_Stock
FROM BOOKS;

--Q25.Count how many books are available in each genre.
SELECT genre,COUNT(book_id) AS Total_Stock
FROM BOOKS
group by genre;

--Q26.Find the average book price for each genre.
SELECT genre,avg(price) AS average_price
FROM BOOKS
group by genre;

--Q27.Find the total stock available for each genre.
SELECT genre ,SUM(stock) AS Total_Stock
FROM BOOKS
group by genre;

--Q28.Find the genres that have more than 10 books.
SELECT genre,COUNT(stock) AS Total_Stock
FROM BOOKS
group by genre
HAVING COUNT(book_id) > 10;


--Q29.Calculate the total revenue generated from all orders.
SELECT SUM(total_amount) as Total_revenue
from orders;

--Q30.Calculate the average order amount.
SELECT avg(total_amount) as Total_order_amount
from orders;

--Q31.Find the total number of customers in the Customers table.
SELECT COUNT(Customer_id) as Total_customer
from customers;

--Q32.Find the number of customers in each country.
SELECT COUNT(customer_id) as Total_customer,Contry
from customers
Group by contry;


--Q33.find the number of customers in each city.
SELECT COUNT(customer_id) as Total_customer,City
from customers
Group by city;

--Q34.Find the total quantity of books sold in each order and display the order ID with quantity.
SELECT order_id,
       SUM(quantity) AS total_quantity_sold
FROM orders
GROUP BY order_id;

--Q35.Find the 10 most expensive books.
SELECT title, price 
from books
order by price desc
LIMIT 10;

--Q36.Find the 10 books with the lowest stock.
SELECT title, price 
from books
order by stock
LIMIT 10;

-- Q37. Find all orders where the Total_Amount is greater than the average order amount.

SELECT order_id, total_amount
FROM orders
WHERE total_amount > (
    SELECT AVG(total_amount)
    FROM orders
);

--Q38.Display each book's Title, Price, and a Price Category:

--Less than 20 → Low
--20 to 40 → Medium
--Greater than 40 → High

--Hint: Think about CASE.
SELECT TITLE,PRICE ,
CASE
WHEN PRICE < 20 THEN 'LOW'
WHEN PRICE  BETWEEN 20 and 40  THEN 'MEDIUM'
ELSE 'HIGH'
END AS PRICE_CATEGORY
FROM BOOKS;

--Q39
--Join the Orders and Customers tables and display:
---Order ID
--Customer Name
--Order Date
--Quantity
--Total Amount
SELECT * FROM CUSTOMERS;
SELECT * FROM ORDERS;
SELECT
O.ORDER_ID,
O.ORDER_DATE,
C.NAME,
O.QUANTITY,
O.TOTAL_AMOUNT
FROM
ORDERS O
LEFT JOIN
CUSTOMERS C
ON 
C.CUSTOMER_ID= O.CUSTOMER_ID;



--Q40

--Join the Orders and Books tables and display:
--Order ID
--Book Title
--Author
--Quantity
SELECT * FROM BOOKS;
SELECT * FROM ORDERS;
SELECT
O.ORDER_ID,
B.TITLE,
B.AUTHOR,
O.QUANTITY
FROM
ORDERS O
RIGHT JOIN
BOOKS B
ON 
B.BOOK_ID= O.BOOK_ID;  
--Q41.Find the total revenue generated for each customer.
SELECT CUSTOMER_ID,SUM(TOTAL_AMOUNT) AS TOTAL_REVENUE
FROM ORDERS
GROUP BY CUSTOMER_ID;

--Q42.Find the total quantity of books purchased by each customer.
SELECT CUSTOMER_ID,SUM(QUANTITY) AS TOTAL_QUANTITY
FROM ORDERS
GROUP BY CUSTOMER_ID;

--Q43.Find the average order amount for each customer.
SELECT CUSTOMER_ID,AVG(TOTAL_AMOUNT) AS TOTAL_AMOUNT
FROM ORDERS
GROUP BY CUSTOMER_ID;

SELECT * FROM ORDERS;


--Q44.Find the customer who has spent the most money.
SELECT CUSTOMER_ID,SUM(TOTAL_AMOUNT) AS TOTAL_REVENUE
FROM ORDERS
GROUP BY CUSTOMER_ID
ORDER BY TOTAL_REVENUE DESC
LIMIT 1;


--Q45.Find the book that has been ordered the most by quantity.
SELECT BOOK_ID,SUM(QUANTITY) AS TOTAL_QUANTITY
FROM ORDERS
GROUP BY BOOK_ID
ORDER BY TOTAL_QUANTITY DESC
LIMIT 1; 
--Q46.Find the total revenue generated by each book.
select book_id,
sum(total_amount)as total_revenue
from orders
group by book_id
order by total_revenue;
select * from books;

--Q47.Find all books whose price is higher than the average book price.
SELECT *
FROM BOOKS
WHERE PRICE > (
    SELECT AVG(PRICE)
    FROM BOOKS
);
select * from orders;
--Q48.Find all customers whose total spending is greater than 100.
select customer_id
from orders
group by customer_id
having sum(total_amount) > 100;
)

--Q49.Find the most expensive book in each genre.
SELECT genre, title, price
FROM (
    SELECT genre,
           title,
           price,
           RANK() OVER (
               PARTITION BY genre
               ORDER BY price DESC
           ) AS price_rank
    FROM books
) AS ranked_books
WHERE price_rank = 1;
--Q50.Find the number of orders placed by each customer, including the customer's name.
SELECT C.NAME, C.CUSTOMER_ID,
       COUNT(O.ORDER_ID) AS TOTAL_ORDERS
FROM CUSTOMERS C
LEFT JOIN ORDERS O
ON C.CUSTOMER_ID = O.CUSTOMER_ID
GROUP BY C.NAME, C.CUSTOMER_ID;
/* =========================================================
   ADVANCED QUERIES — Q51 to Q70
   ========================================================= */

-- Q51. Find the top 5 customers based on total spending.
SELECT CUSTOMER_ID,SUM(TOTAL_AMOUNT) AS TOTAL_SPENDING
FROM ORDERS
GROUP BY CUSTOMER_ID
ORDER BY TOTAL_SPENDING DESC
LIMIT 5;
SELECT * FROM ORDERS;

-- Q52. Find the top 5 books based on total revenue.
SELECT BOOK_ID,SUM(TOTAL_AMOUNT) AS TOTAL_REVENUE
FROM ORDERS
GROUP BY BOOK_ID
ORDER BY TOTAL_REVENUE DESC
LIMIT 5;

-- Q53. Find the average price of books for each author.
SELECT AUTHOR,
       AVG(PRICE) AS AVG_PRICE
FROM BOOKS
GROUP BY AUTHOR;

-- Q54. Find authors who have written more than 3 books.
SELECT * FROM BOOKS;
SELECT AUTHOR, COUNT(*) AS TOTAL_BOOKS
FROM BOOKS
GROUP BY AUTHOR
HAVING COUNT(*) > 3;
-- Q55. Find the genre that generated the highest total revenue.
SELECT b.genre,
       SUM(b.price * o.quantity) AS total_revenue
FROM books b
JOIN orders o
    ON b.book_id = o.book_id
GROUP BY b.genre
ORDER BY total_revenue DESC
LIMIT 1;
-- Q56. Find the genre with the highest average book price.
SELECT GENRE, AVG(PRICE) AS AVG_BOOK_PRICE
FROM BOOKS
GROUP BY GENRE
ORDER BY AVG_BOOK_PRICE DESC
LIMIT 1;

-- Q57. Find books whose stock is below the average stock of all books.
SELECT book_id, title, stock
FROM books
WHERE stock < (
    SELECT AVG(stock)
    FROM books
);
-- Q58. Find customers who have placed more than 3 orders.
select customer_id,count(*) as total_orders
from orders
group by customer_id
having count(*)>3;
-- Q59. Find the customer with the highest number of orders.
select * from orders;
select customer_id ,count(*) as total_orders
from orders
group by customer_id
order by total_orders desc
limit 1;
-- Q60. Find the customer with the highest average order amount.
SELECT customer_id,
       AVG(total_amount) AS avg_order_amount
FROM orders
GROUP BY customer_id
ORDER BY avg_order_amount DESC
LIMIT 1;

-- Q61. Find the book with the highest total quantity sold.
select * from orders;
select book_id, sum(quantity) as total_quantity
from orders
group by  book_id
order by total_quantity desc
limit 1;


-- Q62. Find books that have never been ordered.
select b.book_id, b.title
from books b
left join
orders o
on b.book_id = o.book_id
WHERE o.book_id IS NULL;

-- Q63. Find customers who have never placed an order.
SELECT c.customer_id, c.name
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
-- Q64. Find the total revenue generated by each genre.
select b.genre,sum(o.quantity*b.price) as total_revenue
from books b
left join
orders o
on 
b.book_id= o.book_id
group by b.genre;

-- Q65. Find the total quantity sold for each genre.
select b.genre,sum(o.quantity) as total_quantity
from books b
left join
orders o
on
b.book_id=o.book_id
group by genre;


-- Q66. Find the average order amount for each month.
SELECT EXTRACT(MONTH FROM order_date) AS month,
       AVG(total_amount) AS avg_order_amount
FROM orders
GROUP BY EXTRACT(MONTH FROM order_date)
ORDER BY month;
-- Q67. Find the total revenue generated for each month.
select extract(month from order_date) as month,
sum(o.quantity*b.price) as total_revenue
from orders o
left join
books b
on
b.book_id=o.book_id
group by month;

-- Q68. Find the month with the highest revenue.
select extract(month from order_date) as month,
sum(o.quantity*b.price) as total_revenue
from orders o
left join
books b
on
o.book_id=b.book_id
group by month
order by total_revenue desc 
limit 1;

-- Q69. Find the month with the lowest revenue.
select extract(month from order_date) as month,
sum(o.quantity*b.price) as total_revenue
from orders o
left join
books b
on
o.book_id=b.book_id
group by month
order by total_revenue 
limit 1;
-- Q70. Find the number of orders placed in each month.
select extract(month from order_date) as month,
count(*) as no_of_orders
from orders
group by month
order by month;

/* =========================================================
   ADVANCED SQL — Q71 to Q85
   ========================================================= */

-- Q71. Rank books by price from highest to lowest.
select book_id,title ,price
from books
order by price desc;

select book_id,title,price,
rank() over (order by price desc) as price_rank
from books;


-- Q72. Rank customers based on their total spending.
select * from orders;
select customer_id,sum(total_amount) as total_spending
from orders
group by customer_id
order by total_spending desc ;

select customer_id ,sum(total_amount) as total_spending,
rank() over ( order by sum(total_amount) desc) as ranked_customer
from orders
GROUP BY Customer_id;

-- Q73. Rank genres based on total revenue.
SELECT b.genre,
       SUM(b.price * o.quantity) AS total_revenue,
       RANK() OVER (
           ORDER BY SUM(b.price * o.quantity) DESC
       ) AS revenue_rank
FROM books b
JOIN orders o
    ON b.book_id = o.book_id
GROUP BY b.genre;
-- Q74. Find the top 3 most expensive books in each genre.
 select * from
 (
 select book_id,title ,genre,
rank() over ( partition by genre order by price desc) as top_expensive_book
from books)
as ranked_books
where top_expensive_book<=3;

-- Q75. Find the top 3 customers in each country based on total spending.
SELECT *
FROM (
    SELECT c.customer_id,
           c.contry,
           SUM(o.total_amount) AS total_spending,
           RANK() OVER (
               PARTITION BY c.contry
               ORDER BY SUM(o.total_amount) DESC
           ) AS customer_rank
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.contry
) AS ranked_customers
WHERE customer_rank <= 3;

-- Q76. Calculate the percentage contribution of each genre to total revenue.
SELECT b.genre,
       SUM(o.quantity * b.price) AS genre_revenue,
       ROUND(
           SUM(o.quantity * b.price) * 100.0 /
           SUM(SUM(o.quantity * b.price)) OVER (),
           2
       ) AS percentage_contribution
FROM books b
JOIN orders o
    ON b.book_id = o.book_id
GROUP BY b.genre;

-- Q77. Calculate the percentage contribution of each book to total revenue.

SELECT b.book_id,
       b.title,
       SUM(o.quantity * b.price) AS book_revenue,
       ROUND(
           SUM(o.quantity * b.price) * 100.0 /
           SUM(SUM(o.quantity * b.price)) OVER (),
           2
       ) AS percentage_contribution
FROM books b
JOIN orders o
    ON b.book_id = o.book_id
GROUP BY b.book_id, b.title;
-- Q78. Calculate a running total of revenue by order date.

SELECT order_date,
       daily_revenue,
       SUM(daily_revenue) OVER (ORDER BY order_date) AS running_total
FROM (
    SELECT order_date,
           SUM(total_amount) AS daily_revenue
    FROM orders
    GROUP BY order_date
) AS daily_sales
ORDER BY order_date;
-- Q79. Find the previous order amount for each customer.
SELECT customer_id,
       order_id,
       order_date,
       total_amount,
       LAG(total_amount) OVER (
           PARTITION BY customer_id
           ORDER BY order_date
       ) AS previous_order_amount
FROM orders;

-- Q80. Find the difference between the current order amount and the previous order amount for each customer.

SELECT customer_id,
       order_id,
       order_date,
       total_amount AS current_order_amount,
       LAG(total_amount) OVER (
           PARTITION BY customer_id
           ORDER BY order_date
       ) AS previous_order_amount,
       total_amount - LAG(total_amount) OVER (
           PARTITION BY customer_id
           ORDER BY order_date
       ) AS difference
FROM orders;
-- Q81. Find each customer's first order date.
SELECT customer_id,
       MIN(order_date) AS first_order_date
FROM orders
GROUP BY customer_id;
-- Q82. Find each customer's most recent order date.
SELECT customer_id,
       Max(order_date) AS recent_order_date
FROM orders
GROUP BY customer_id;
-- Q83. Calculate the number of days between each customer's first and latest order.
SELECT customer_id,
       MIN(order_date) AS first_order_date,
       MAX(order_date) AS latest_order_date,
       MAX(order_date) - MIN(order_date) AS days_difference
FROM orders
GROUP BY customer_id;
-- Q84. Find customers whose latest order amount is greater than their average order amount.
WITH customer_orders AS (
    SELECT customer_id,
           order_id,
           order_date,
           total_amount,
           AVG(total_amount) OVER (
               PARTITION BY customer_id
           ) AS average_order_amount,
           ROW_NUMBER() OVER (
               PARTITION BY customer_id
               ORDER BY order_date DESC
           ) AS rn
    FROM orders
)
SELECT customer_id,
       order_id,
       order_date,
       total_amount AS latest_order_amount,
       average_order_amount
FROM customer_orders
WHERE rn = 1
  AND total_amount > average_order_amount;
-- Q85. Find books whose revenue is higher than the average book revenue.
SELECT *
FROM (
    SELECT b.book_id,
           b.title,
           SUM(o.quantity * b.price) AS book_revenue
    FROM books b
    JOIN orders o
        ON b.book_id = o.book_id
    GROUP BY b.book_id, b.title
) AS book_revenues
WHERE book_revenue > (
    SELECT AVG(book_revenue)
    FROM (
        SELECT SUM(o.quantity * b.price) AS book_revenue
        FROM books b
        JOIN orders o
            ON b.book_id = o.book_id
        GROUP BY b.book_id
    ) AS avg_revenues
);


/* =========================================================
   BUSINESS ANALYSIS — Q86 to Q100
   ========================================================= */

-- Q86. Identify the top 10 books by revenue.
SELECT b.book_id,
       b.title,
       SUM(o.quantity * b.price) AS total_revenue
FROM books b
JOIN orders o
    ON b.book_id = o.book_id
GROUP BY b.book_id, b.title
ORDER BY total_revenue DESC
LIMIT 10;


-- Q87. Identify the top 10 customers by total spending.
SELECT customer_id,
       SUM(total_amount) AS total_spending
FROM orders
GROUP BY customer_id
ORDER BY total_spending DESC
LIMIT 10;
-- Q88. Identify the top 5 genres by revenue.
SELECT b.genre,
       SUM(o.quantity * b.price) AS total_revenue
FROM books b
JOIN orders o
    ON b.book_id = o.book_id
GROUP BY b.genre
ORDER BY total_revenue DESC
LIMIT 5;
-- Q89. Find low-stock books that have high sales.
SELECT b.book_id,
       b.title,
       b.stock,
       SUM(o.quantity) AS total_sales
FROM books b
JOIN orders o
    ON b.book_id = o.book_id
GROUP BY b.book_id, b.title, b.stock
HAVING b.stock < (
    SELECT AVG(stock)
    FROM books
)
AND SUM(o.quantity) > (
    SELECT AVG(total_sales)
    FROM (
        SELECT SUM(quantity) AS total_sales
        FROM orders
        GROUP BY book_id
    ) AS sales_data
);
SELECT * FROM BOOKS;

-- Q90. Find expensive books that have low sales.
SELECT b.book_id,
       b.title,
       b.price,
       SUM(o.quantity) AS total_sales
FROM books b
JOIN orders o
ON b.book_id = o.book_id
GROUP BY b.book_id, b.title, b.price
HAVING b.price > (
    SELECT AVG(price)
    FROM books
)
AND SUM(o.quantity) < (
    SELECT AVG(total_sales)
    FROM (
        SELECT SUM(quantity) AS total_sales
        FROM orders
        GROUP BY book_id
    ) AS sales_data
)
ORDER BY total_sales
LIMIT 5;

-- Q91. Find the most profitable-looking genre based on price and sales volume.
SELECT b.genre,
       SUM(b.price * o.quantity) AS total_revenue
FROM books b
JOIN orders o
    ON b.book_id = o.book_id
GROUP BY b.genre
ORDER BY total_revenue DESC
LIMIT 1;
-- Q92. Find the authors generating the highest revenue.
SELECT b.author,
       SUM(b.price * o.quantity) AS total_revenue
FROM books b
JOIN orders o
    ON b.book_id = o.book_id
GROUP BY b.author
ORDER BY total_revenue DESC;
-- Q93. Find the authors with the highest number of books sold.
SELECT b.author,
       SUM(o.quantity) AS total_books_sold
FROM books b
JOIN orders o
    ON b.book_id = o.book_id
GROUP BY b.author
ORDER BY total_books_sold DESC;
-- Q94. Find customers who spend more than the average customer spending.
SELECT customer_id,
       SUM(total_amount) AS total_spending
FROM orders
GROUP BY customer_id
HAVING SUM(total_amount) > (
    SELECT AVG(customer_spending)
    FROM (
        SELECT SUM(total_amount) AS customer_spending
        FROM orders
        GROUP BY customer_id
    ) AS avg_spending
);
-- Q95. Find customers who place orders frequently but have low average order value.
SELECT customer_id,
       COUNT(order_id) AS total_orders,
       AVG(total_amount) AS avg_order_value
FROM orders
GROUP BY customer_id
HAVING COUNT(order_id) > (
    SELECT AVG(order_count)
    FROM (
        SELECT COUNT(order_id) AS order_count
        FROM orders
        GROUP BY customer_id
    ) AS order_data
)
AND AVG(total_amount) < (
    SELECT AVG(total_amount)
    FROM orders
);
-- Q96. Find customers who place fewer orders but have high average order value.
SELECT customer_id,
       COUNT(order_id) AS total_orders,
       AVG(total_amount) AS avg_order_value
FROM orders
GROUP BY customer_id
HAVING COUNT(order_id) < (
    SELECT AVG(order_count)
    FROM (
        SELECT COUNT(order_id) AS order_count
        FROM orders
        GROUP BY customer_id
    ) AS order_data
)
AND AVG(total_amount) > (
    SELECT AVG(total_amount)
    FROM orders
);
-- Q97. Find the best-selling book in each genre.
SELECT *
FROM (
    SELECT b.genre,
           b.book_id,
           b.title,
           SUM(o.quantity) AS total_books_sold,
           RANK() OVER (
               PARTITION BY b.genre
               ORDER BY SUM(o.quantity) DESC
           ) AS sales_rank
    FROM books b
    JOIN orders o
        ON b.book_id = o.book_id
    GROUP BY b.genre, b.book_id, b.title
) AS ranked_books
WHERE sales_rank = 1;



-- Q98. Find the highest-revenue customer in each country.
SELECT *
FROM (
    SELECT c.contry,
           c.customer_id,
           c.name,
           SUM(o.total_amount) AS total_revenue,
           RANK() OVER (
               PARTITION BY c.contry
               ORDER BY SUM(o.total_amount) DESC
           ) AS revenue_rank
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    GROUP BY c.contry, c.customer_id, c.name
) AS ranked_customers
WHERE revenue_rank = 1;
-- Q99. Create a business summary showing:
-- Total Customers
-- Total Orders
-- Total Books Sold
-- Total Revenue
-- Average Order Value
SELECT 
    (SELECT COUNT(*) FROM customers) AS total_customers,
    COUNT(order_id) AS total_orders,
    SUM(quantity) AS total_books_sold,
    SUM(total_amount) AS total_revenue,
    ROUND(AVG(total_amount), 2) AS average_order_value
FROM orders;
-- Q100. Create a final book performance report showing:
-- Book Title
-- Author
-- Genre
-- Price
-- Stock
-- Total Quantity Sold
-- Total Revenue
-- Sales Rank
SELECT b.title,
       b.author,
       b.genre,
       b.price,
       b.stock,
       SUM(o.quantity) AS total_quantity_sold,
       SUM(o.quantity * b.price) AS total_revenue,
       RANK() OVER (
           ORDER BY SUM(o.quantity) DESC
       ) AS sales_rank
FROM books b
JOIN orders o
    ON b.book_id = o.book_id
GROUP BY b.book_id,
         b.title,
         b.author,
         b.genre,
         b.price,
         b.stock
ORDER BY sales_rank;