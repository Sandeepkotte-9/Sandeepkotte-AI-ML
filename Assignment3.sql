1. display all customer details who have made more than 5 payments.

SELECT * FROM sakila.customer;
SELECT * FROM sakila.payment;

SELECT c.customer_id,c.first_name,c.last_name
FROM sakila.customer
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id
HAVING COUNT(p.payment_id) > 5;

2. Find the names of actors who have acted in more than 10 film

SELECT * FROM sakila.film;
SELECT a.first_name, a.last_name
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name
HAVING COUNT(fa.film_id) > 10;

3. Find the names of customers who never made a payment.

SELECT * FROM sakila.payment;
SELECT c.first_name, c.last_name
FROM customer c
WHERE c.customer_id NOT IN (
    SELECT DISTINCT p.customer_id
    FROM payment p
);

4. List all films whose rental rate is higher than the average rental rate of all films.

SELECT * FROM sakila.film;
SELECT title, rental_rate
FROM film
WHERE rental_rate > (
    SELECT AVG(rental_rate)
    FROM film
);

5. List the titles of films that were never rented

SELECT * FROM sakila.film;
SELECT title
FROM film
WHERE film_id NOT IN (
    SELECT DISTINCT i.film_id
    FROM inventory i
    JOIN rental r ON r.inventory_id = i.inventory_id
);

6. Display the customers who rented films in the same month as customer with ID 5.

SELECT * FROM sakila.customer;
SELECT DISTINCT c.customer_id, c.first_name, c.last_name
FROM customer c
JOIN rental r ON r.customer_id = c.customer_id
WHERE MONTH(r.rental_date) IN (
    SELECT DISTINCT MONTH(r2.rental_date)
    FROM rental r2
    WHERE r2.customer_id = 5
)
AND c.customer_id <> 5;


7. Find all staff members who handled a payment greater than the average payment amount.

SELECT * FROM sakila.payment;
SELECT DISTINCT s.staff_id, s.first_name, s.last_name
FROM staff s
JOIN payment p ON p.staff_id = s.staff_id
WHERE p.amount > (
    SELECT AVG(amount)
    FROM payment
);

8. Show the title and rental duration of films whose rental duration is greater than the average.

SELECT * FROM sakila.film;
SELECT title, rental_duration
FROM film
WHERE rental_duration > (
    SELECT AVG(rental_duration)
    FROM film
);

9. Find all customers who have the same address as customer with ID 1

SELECT * FROM sakila.customer;
SELECT c.customer_id, c.first_name, c.last_name
FROM customer c
WHERE c.address_id = (
    SELECT address_id
    FROM customer
    WHERE customer_id = 1
)
AND c.customer_id <> 1;

10. List all payments that are greater than the average of all payments.
SELECT * FROM sakila.payment;
SELECT *
FROM payment
WHERE amount > (
    SELECT AVG(amount)
    FROM payment
);

