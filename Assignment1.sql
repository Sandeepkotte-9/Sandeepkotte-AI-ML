Get all customers whose first name starts with 'J' and who are active.

SELECT * FROM sakila.customer;

SELECT *
FROM sakila.customer
WHERE first_name LIKE 'J%'
  AND active = 1;
  ---------------------------------
  Find all films where the title contains the word 'ACTION' or the description contains 'WAR'.
  
  SELECT *
FROM film
WHERE title LIKE '%ACTION%'
   OR description LIKE '%WAR%';
   ---------------------------------
    List all customers whose last name is not 'SMITH' and whose first name ends with 'a'.
    
   SELECT *
FROM customer
WHERE last_name <> 'SMITH'
  AND first_name LIKE '%a';
  ---------------------------
  Count how many customers exist in each store who have active status = 1.
  
 SELECT store_id, COUNT(*) AS active_customer_count
FROM sakila.customer
WHERE active = 1
GROUP BY store_id;


---------------------------------------
Get all films where the rental rate is greater than 3.0 and the replacement cost is not null.

SELECT * FROM sakila.film

SELECT *
FROM film
WHERE rental_rate > 3.0
  AND replacement_cost IS NOT NULL;
-------------------------------------
Show distinct film ratings available in the film table.

SELECT * FROM sakila.film;
SELECT DISTINCT rating
FROM sakila.film;
--------------------------------------------
Find the number of films for each rental duration where the average length is more than 100 minutes.

SELECT rental_duration, COUNT(*) AS film_count, AVG(length) AS avg_length
FROM sakila.film
GROUP BY rental_duration
HAVING AVG(length) > 100;

-----------------------------------------
List payment dates and total amount paid per date, but only include days where more than 100 payments were made.

SELECT CAST(payment_date AS DATE) AS pay_date,
       SUM(amount) AS total_amount,
       COUNT(*) AS payment_count
FROM sakila.payment
GROUP BY CAST(payment_date AS DATE)
HAVING COUNT(*) > 100;
--------------------------------------
 Find customers whose email address is null or ends with '.org'.
 
SELECT *
FROM sakila.customer
WHERE email IS NULL
   OR email LIKE '%.org';

-----------------------------------------
List all films with rating 'PG' or 'G', and order them by rental rate in descending order.

select * from sakila.film
where  rating ='pg' or rating ='g'
order by rental_rate desc;
------------------------------
Count how many films exist for each length where the film title starts with 'T' and the count is more than 5.

SELECT length, COUNT(*) AS film_count
FROM sakila.film
WHERE title LIKE 'T%'
GROUP BY length
HAVING COUNT(*) > 5;
----------------------------------
List all actors who have appeared in more than 10 films.

SELECT * FROM sakila.film_actor;
SELECT actor_id, COUNT(film_id) AS total_films
FROM sakila.film_actor
GROUP BY actor_id
HAVING COUNT(film_id) > 10;
----------------------------------------
Find the top 5 films with the highest rental rates and longest lengths combined, ordering by rental rate first and length second.

SELECT * FROM sakila.film;
SELECT title, rental_rate, length
FROM sakila.film
ORDER BY rental_rate DESC, length DESC
LIMIT 5;
--------------------------------------
Show all customers along with the total number of rentals they have made, ordered from most to least rentals.

SELECT * FROM sakila.customer;

SELECT c.customer_id, c.first_name, c.last_name, COUNT(r.rental_id) AS total_rentals
FROM customer_id
LEFT JOIN rental r ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_rentals DESC;


-----------------------------------
List the film titles that have never been rented.

SELECT * FROM sakila.film;

SELECT 
    f.title
FROM film f
LEFT JOIN inventory i 
    ON f.film_id = i.film_id
LEFT JOIN rental r 
    ON i.inventory_id = r.inventory_id
WHERE r.rental_id IS NULL;


