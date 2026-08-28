INSERT INTO gusets('id','first_name','last_name','phone','email','nationaltiy','passport_in','nationaltiy_id') VALUE
( 1, 'Awa' ,'Jallow','220-301-1001 ','awa.jallow@gmail.com','Gambian','NULL','GMB-001234')

INSERT INTO payments ('id','reservation_id','amount','mothed','pait_at') VALUE
( 11, '1,4500.00', 'cash',' 2026-08-01'	)

INSERT INTO reservation('id', 'gusets_id','room_id','staff_id','check_in','check_out','status') VALUE
( 11, '1', '101', '1', '2026-08-10', '2026-08-15', '1')

INSERT INTO room('id','room_type','room_number','floor','status') VALUE
( 1, '1', '101', '1', 'available')

INSERT INTO room_type('id','name','base_rate', 'capacity''description') VALUE
( 1, 'Standard Room', '2500.00', '2' ,'Cozy room with 1 double bed, AC, and free WiFi. Id_guests.')

INSERT INTO staff('id','first_name','last_name','phone','email','role','hire_date') VALUE
(1,'Omra','Saine','omar.saine@hotelgm.com','220-311-1111','Front Desk','2024-03-01')