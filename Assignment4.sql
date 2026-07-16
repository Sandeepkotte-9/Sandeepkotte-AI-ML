1. List all customers along with the films they have rented.
SELECT * FROM sakila.film;

SELECT c.customer_id, c.first_name, c.last_name, f.title
FROM customer c
JOIN rental r ON r.customer_id = c.customer_id
JOIN inventory i ON i.inventory_id = r.inventory_id
JOIN film f ON f.film_id = i.film_id
ORDER BY c.customer_id;

2. List all customers and show their rental count, including those who haven't rented any films.

SELECT * FROM sakila.rental;
SELECT c.customer_id, c.first_name, c.last_name, COUNT(r.rental_id) AS rental_count
FROM customer c
LEFT JOIN rental r ON r.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY rental_count DESC;

3. Show all films along with their category. Include films that don't have a category assigned.

SELECT * FROM sakila.film;
SELECT f.title, cat.name AS category_name
FROM film f
LEFT JOIN film_category fc ON fc.film_id = f.film_id
LEFT JOIN category cat ON cat.category_id = fc.category_id
ORDER BY f.title;

4. Show all customers and staff emails from both customer and staff tables using a full outer join (simulate using LEFT + RIGHT + UNION).

SELECT * FROM sakila.customer;
SELECT c.email AS customer_email, s.email AS staff_email
FROM customer c
LEFT JOIN staff s ON c.store_id = s.store_id

UNION

SELECT c.email AS customer_email, s.email AS staff_email
FROM customer c
RIGHT JOIN staff s ON c.store_id = s.store_id;

5. Find all actors who acted in the film "ACADEMY DINOSAUR".

SELECT * FROM sakila.film;

SELECT a.first_name, a.last_name
FROM actor a
JOIN film_actor fa ON fa.actor_id = a.actor_id
JOIN film f ON f.film_id = fa.film_id
WHERE f.title = 'ACADEMY DINOSAUR';

6. List all stores and the total number of staff members working in each store, even if a store has no staff.

SELECT * FROM sakila.store;
SELECT st.store_id, COUNT(s.staff_id) AS total_staff
FROM store st
LEFT JOIN staff s ON s.store_id = st.store_id
GROUP BY st.store_id
ORDER BY st.store_id;


7. List the customers who have rented films more than 5 times. Include their name and total rental count.

SELECT * FROM sakila.film;
SELECT c.customer_id, c.first_name, c.last_name, COUNT(r.rental_id) AS total_rentals
FROM customer c
JOIN rental r ON r.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(r.rental_id) > 5
ORDER BY total_rentals DESC;


