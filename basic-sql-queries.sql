-- Query to retrieve active customers ordered by name
SELECT customer_id, full_name, email
FROM customers
WHERE status = 'Active'
ORDER BY full_name ASC;
