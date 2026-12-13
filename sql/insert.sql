-- Sample data for "Blue Oak Library System"

INSERT INTO LIBRARY_SYSTEM (lib_name, main_phone, main_address, email)
VALUES ('Blue Oak Library', '949-444-3030', '141 Ocean Blvd, Newport Beach, CA 92660', 'info@blueoaklibrary.com');

INSERT INTO LIBRARY_BRANCH (branch_id, library_name, branch_name, hours_open, phone_number, city, state_loc, zip_code)
VALUES (1, 'Blue Oak Library', 'Newport Beach Coastal Branch', 'Mon-Sun 09:00am - 10:00pm', '949-444-5050', 'Newport Beach', 'CA', '92660'),
(2, 'Blue Oak Library', 'Laguna Beach Branch', 'Mon-Sat 09:00am - 07:00pm', '949-151-4232', 'Laguna Beach', 'CA', '92651'),
(3, 'Blue Oak Library', 'Irvine Branch', 'Mon-Sat 09:00am - 09:00pm', '949-800-7777', 'Irvine', 'CA', '92617');

INSERT INTO STAFF (staff_id, brnch_id, f_name, l_name, middle, email, phone_number, salary)
VALUES (1, 1, 'Audrey', 'Smith', 'Laura', 'audreylaura.smith@blueoaklibrary.com', '949-747-9090', 70000.00),
(2, 2, 'Adam', 'Brown', NULL, 'adam.brown@blueoaklibrary.com', '714-470-5555', 65000.00),
(3, 1, 'Anna', 'Ocean', 'Marie', 'anna-marie.ocean@blueoaklibrary.com', '949-454-3773', 50000.00),
(4, 3, 'Will', 'White', NULL, 'w.white@blueoaklibrary.com', '949-385-7227', 46000.00),
(5, 3, 'Alice', 'Stone', NULL, 'alice.stone@blueoaklibrary.com', '714-900-1010', 63000.00);

INSERT INTO LIBRARIAN (staff_id, speciality_area)
VALUES (2, 'Novel'),
(5, 'Fiction');

INSERT INTO MANAGER (staff_id, office_number)
VALUES (1, '200A');

INSERT INTO ASSISTANT (staff_id, shift)
VALUES (3, 'Morning'),
(4, 'Evening');

INSERT INTO PUBLISHER (publisher_id, pub_name, city, country)
VALUES (1, 'Penguin Books', 'London', 'UK'),
(2, 'Pearson', 'New York', 'USA'),
(3, 'Sunset Beach Publishing', 'Los Angeles', 'USA');

INSERT INTO AUTHOR (author_id, f_name, l_name, middle)
VALUES (1, 'Jane', 'Austen', NULL),
(2, 'Leo', 'Tolstoy', 'N.'),
(3, 'Fyodor', 'Dostoevsky', 'M.'),
(4, 'Charlotte', 'Bronte', NULL),
(5, 'Erich', 'Remarque', 'Maria');

INSERT INTO BOOK (book_id, book_pub_id, title, book_language, genre, book_format, pub_year)
VALUES (1, 1, 'Pride and Prejudice', 'English', 'Fiction', 'Hardcover', 1813),
(2, 2, 'Anna Karenina', 'English', 'Novel', 'Hardcover', 1878),
(3, 2, 'Crime and Punishment', 'English', 'Novel', 'Paperback', 1866),
(4, 3, 'Jane Eyre', 'English', 'Fiction', 'Paperback', 1847),
(5, 1, 'Arch of Triumph', 'German', 'Novel', 'Hardcover', 1945),
(6, 3, 'White Nights', 'Russian', 'Fiction', 'Paperback', 1848);

INSERT INTO WRITES (author_id, book_id)
VALUES (1, 1), -- Jane Austen "Pride and Prejudice"
(2, 2), -- Leo N. Tolstoy "Anna Karenina"
(3, 3), -- Fyodor M. Dostoevsky "Crime and Punishment"
(4, 4), -- Charlotte Bronte "Jane Eyre"
(5, 5), -- Erich Maria Remarque "Arch of Triumph"
(3, 6); -- Fyodor M. Dostoevsky "White Nights"

INSERT INTO BOOK_COPY (copy_id, book_id, brnch_id, shelf_location, bc_status)
VALUES (1, 1, 1, 'FIC AUS P1', 'Available'),
(2, 1, 2, 'FIC AUS P3', 'Available'),
(3, 2, 3, 'NOV TOL E8', 'Available'),
(4, 3, 1, 'NOV DOS F7', 'Loaned'), -- loaned
(5, 3, 2, 'NOV DOS C3', 'Available'),
(6, 4, 3, 'FIC BRO G1', 'Available'),
(7, 4, 1, 'FIC BRO F9', 'Available'),
(8, 5, 2, 'NOV REM PK3', 'Loaned'), -- loaned
(9, 5, 1, 'NOV REM T2', 'Available'),
(10, 6, 3, 'FIC DOS D4', 'Available'),
(11, 6, 2, 'FIC DOS H8', 'Damaged');

INSERT INTO MEMBERSHIP (membership_id, membership_type, duration, max_allowed)
VALUES (1, 'Standard', 365, 7),
(2, 'Premium', 365, 20),
(3, 'Monthly', 30, 3);

INSERT INTO LIBRARY_MEMBER (member_id, membership_id, phone_number, email, city, state_loc, zip_code)
VALUES (100, 1, '949-850-9779', 's.wang@gmail.com', 'Irvine', 'CA', '92615'),
(101, 2, '949-400-6060', 'shawnwhite@gmail.com', 'Newport Beach', 'CA', '92664'),
(102, 1, '949-899-9999', 'irvinecollege@gmail.com', 'Irvine', 'CA', '92611'),
(103, 2, '949-765-8902', 'lbbookclub@gmail.com', 'Laguna Beach', 'CA', '92667'),
(104, 3, '949-777-4545', 'marialee@gmail.com', 'Newport Beach', 'CA', '92663'),
(105, 1, '949-555-0101', 'andrewberch@gmail.com', 'Laguna Niguel', 'CA', '92607');

INSERT INTO PERSONAL (member_id, f_name, l_name, middle, date_of_birth)
VALUES (100, 'Sofia', 'Wang', NULL, '2000-05-27'),
(101, 'Shawn', 'White', 'H.', '1998-08-15'),
(104, 'Maria', 'Lee', NULL, '1991-04-14'),
(105, 'Andrew', 'Berch', 'F.', '2001-01-09');

INSERT INTO ORGANIZATIONAL (member_id, org_name)
VALUES (102, 'Irvine Community College'),
(103, 'Laguna Beach Book Club');

INSERT INTO LOAN (loan_id, copy_id, staff_id, member_id, loan_date, due_date, return_date, loan_status)
VALUES (1, 4, 1, 101, '2024-10-01', '2024-11-01', NULL, 'Loaned'), -- overdue
(2, 8, 2, 103, '2024-09-10', '2024-10-10', NULL, 'Loaned'), -- overdue
(3, 3, 4, 100, '2024-07-01', '2024-08-01', '2024-07-27', 'Returned'),
(4, 1, 3, 104, '2024-05-10', '2024-06-10', '2024-06-15', 'Returned'); -- returned late

INSERT INTO FINE (fine_id, loan_fine_id, f_date, f_amount, f_reason, fine_status)
VALUES (1, 2, '2024-10-20', 10.00, 'Overdue', 'Unpaid'),
(2, 4, '2024-05-10', 5.00, 'Overdue', 'Paid'),
(3, 1, '2024-11-11', 10.00, 'Overdue', 'Unpaid');

INSERT INTO RESERVATION (reservation_id, book_rs_id, member_rs_id, rs_status, request_date, exp_date)
VALUES (1, 3, 104, 'Active', '2025-11-30', '2025-12-30'),
(2, 2, 102, 'Cancelled', '2025-06-01', '2025-07-01'),
(3, 5, 101, 'Active', '2025-11-25', '2025-12-25');
