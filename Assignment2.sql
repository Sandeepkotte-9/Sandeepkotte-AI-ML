
SELECT * FROM sakila.customer;

SELECT first_name, last_name, email, COUNT(*) AS duplicate_count
FROM  sakila.customer
GROUP BY first_name, last_name, email
HAVING COUNT(*) > 1;
----------------------------------------
Number of times letter 'a' is repeated in film descriptions

SELECT * FROM sakila.film;
SELECT SUM(
         LENGTH(LOWER(description)) - LENGTH(REPLACE(LOWER(description), 'a', ''))
       ) AS total_a_count
FROM sakila.film;
 
-- Per-film breakdown:
SELECT film_id, title,
       LENGTH(LOWER(description)) - LENGTH(REPLACE(LOWER(description), 'a', '')) AS a_count
FROM sakila.film;
----------------------------------------
Number of times each vowel is repeated in film descriptions

SELECT * FROM sakila.film;

SELECT
  SUM(LENGTH(LOWER(description)) - LENGTH(REPLACE(LOWER(description), 'a', ''))) AS count_a,
  SUM(LENGTH(LOWER(description)) - LENGTH(REPLACE(LOWER(description), 'e', ''))) AS count_e,
  SUM(LENGTH(LOWER(description)) - LENGTH(REPLACE(LOWER(description), 'i', ''))) AS count_i,
  SUM(LENGTH(LOWER(description)) - LENGTH(REPLACE(LOWER(description), 'o', ''))) AS count_o,
  SUM(LENGTH(LOWER(description)) - LENGTH(REPLACE(LOWER(description), 'u', ''))) AS count_u
FROM sakila.film;
---------------------------------------
 Display the payments made by each customer
        1. Month wise
        2. Year wise
        3. Week wise
        
SELECT * FROM sakila.payment;
SELECT 
    customer_id,
    YEAR(payment_date) AS pay_year,
    MONTH(payment_date) AS pay_month,
    SUM(amount) AS total_paid
FROM sakila.payment
GROUP BY customer_id, YEAR(payment_date), MONTH(payment_date)
ORDER BY customer_id, pay_year, pay_month;
--------------------------------------------------
Check if any given year is a leap year or not. You need not consider any table from sakila database. Write within the select query with hardcoded date

SELECT * FROM sakila.payment;

SELECT '2029-01-01' AS input_date,
       CASE
         WHEN (YEAR('2024-01-01') % 4 = 0 AND YEAR('2024-01-01') % 100 <> 0)
              OR (YEAR('2024-01-01') % 400 = 0)
         THEN 'Leap Year'
         ELSE 'Not a Leap Year'
       END AS leap_year_status;
------------------------------------------------
Display number of days remaining in the current year from today.

SELECT DATEDIFF(
         CONCAT(YEAR(CURDATE()), '-10-20'),
         CURDATE()
       ) AS days_remaining_in_year;
       -------------------------------------
       
       Display quarter number(Q1,Q2,Q3,Q4) for the payment dates from payment table.
       
       SELECT * FROM sakila.payment;
       SELECT payment_id,
       payment_date,
       CONCAT('Q', QUARTER(payment_date)) AS payment_quarter
FROM sakila.payment;


