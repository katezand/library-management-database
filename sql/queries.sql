-- FR1 - List available books at a library branch
SELECT DISTINCT -- DISTINCT removes duplicates from the result rows
    b.book_id,
    b.title
-- books with their id and title will be listed
FROM BOOK b -- to show which books are available
JOIN BOOK_COPY bc ON b.book_id = bc.book_id -- for each book attach rows from book copy that belong to that book
WHERE bc.brnch_id = 1 -- keep only the copies at branch id = n. 1 should be replced with the desired branch_id
AND bc.bc_status = 'Available'; -- filter book copies to only 'Available' ones

-- FR2 - Show all loans for a library member
SELECT
    loan_id,
    copy_id,
    loan_date,
    due_date,
    return_date,
    loan_status
FROM LOAN -- all loan info is stored
WHERE member_id = 100; -- list of loans where a particular member borrowed a book. 100 should be replaced with the desired member_id

-- FR3 - View active reservations for a book
SELECT
    reservation_id,
    member_rs_id,
    request_date,
    exp_date,
    rs_status
FROM RESERVATION
WHERE book_rs_id = 5 -- keep only reservations that were made for the book with id n. 5 shold be replaced with the desired book_rs_id
AND rs_status = 'Active'; -- filter reservation status to only 'Active'

-- FR4 - List overdue loans, including information about who borrowed and which book
SELECT 
    l.loan_id,
    lm.member_id,
    b.title,
    l.loan_date,
    l.due_date
FROM LOAN l
JOIN LIBRARY_MEMBER lm ON l.member_id = lm.member_id -- each loan has the library member loan row attached
JOIN BOOK_COPY bc ON l.copy_id = bc.copy_id -- which copy was loaned
JOIN BOOK b ON bc.book_id = b.book_id -- from the book copy we get the book title
WHERE l.due_date < CURDATE() -- due date for the return is earlier than current date
AND l.return_date IS NULL; -- it has not been returned yet

-- FR5 - List all books by a selected author
SELECT
    b.book_id,
    b.title
FROM BOOK b
JOIN WRITES w ON b.book_id = w.book_id -- connect books to the writes relationship table 
JOIN AUTHOR au ON au.author_id = w.author_id -- connect to the author
WHERE au.f_name = 'Jane'
AND au.l_name = 'Austen'; -- change first/last name to select a different author