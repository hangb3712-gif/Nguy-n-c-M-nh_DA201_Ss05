USE sakila;

/* NHIỆM VỤ 1: Thêm khách hàng mới ANNA HILL */
INSERT INTO customer (store_id, first_name, last_name, email, address_id)
VALUES (2, 'ANNA', 'HILL', 'anna.hill@sakilacustomer.org', 5);



/* NHIỆM VỤ 2: Cập nhật email của các khách hàng tên JENNIFER */
SET SQL_SAFE_UPDATES = 0;

UPDATE customer
SET email = REPLACE(email, '@sakilacustomer.org', '@sakilacustomer.com')
WHERE first_name = 'JENNIFER'
  AND email LIKE '%@sakilacustomer.org';

SET SQL_SAFE_UPDATES = 1;



/* NHIỆM VỤ 3: Tạm khóa tài khoản khách hàng có id = 25 */
UPDATE customer
SET active = 0
WHERE customer_id = 25;
