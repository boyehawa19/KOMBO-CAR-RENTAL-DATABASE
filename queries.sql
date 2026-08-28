- 1. SELECT * from a table
SELECT * FROM guests;

-- 2. SELECT of specific columns
SELECT name, room_type_id 
FROM room_types;  -- you had 'rooms' but 'name' is in room_types

-- 3. SELECT with WHERE - 3 different filters
SELECT * FROM reservations WHERE guest_id = 5; -- fixed: guest_id not guests
SELECT * FROM reservations WHERE room_id = 102; -- fixed: room_id
SELECT * FROM reservations WHERE check_in = '2026-08-01' AND check_out = '2026-08-05'; -- fixed column \\\names
-- 4. SELECT with ORDER BY ASC and DESC
SELECT id, first_name, last_name 
FROM guests 
ORDER BY last_name ASC; -- A-Z

SELECT id, amount, paid_at 
FROM payments 
ORDER BY amount DESC; -- Highest payment first

-- 5. SELECT with LIMIT
SELECT * FROM reservations ORDER BY check_in DESC LIMIT 3;

-- 6. INNER JOIN - 3 examples
-- Join 1: 2 tables
SELECT r.id, g.first_name, g.last_name, r.check_in
FROM reservations r
INNER JOIN guests g ON r.guest_id = g.id;

-- Join 2: 2 tables  
SELECT rm.room_number, rt.name, rt.base_rate
FROM rooms rm
INNER JOIN room_types rt ON rm.room_type_id = rt.id;

-- Join 3: 3+ tables
SELECT r.id, g.first_name, rm.room_number, s.first_name AS staff_name
FROM reservations r
INNER JOIN guests g ON r.guest_id = g.id
INNER JOIN rooms rm ON r.room_id = rm.id
INNER JOIN staff s ON r.staff_id = s.id;

-- 7. JOIN with WHERE filter
SELECT r.id, g.first_name, rm.room_number
FROM reservations r
INNER JOIN guests g ON r.guest_id = g.id
INNER JOIN rooms rm ON r.room_id = rm.id
WHERE r.status = 'confirmed';

--8. UPDATE - 2 statements
UPDATE guests SET phone = '+220 301-1001' WHERE id = 1;
UPDATE reservations SET status = 'checked-out' WHERE id = 4;

-- 9. DELETE - 1 statement
DELETE FROM reservations WHERE status = 'cancelled';R
