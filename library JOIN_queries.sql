USE library_management;

SELECT
    Members.member_name,
    Borrowings.book_id,
    Borrowings.borrow_date,
    Borrowings.return_date
FROM Members
INNER JOIN Borrowings
ON Members.member_id = Borrowings.member_id;

SELECT
    Members.member_name,
    Borrowings.book_id,
    Borrowings.borrow_date
FROM Members
LEFT JOIN Borrowings
ON Members.member_id = Borrowings.member_id
ORDER BY Members.member_name;

SELECT
    Members.member_name,
    Borrowings.borrow_date,
    Borrowings.return_date
FROM Borrowings
RIGHT JOIN Members
ON Borrowings.member_id = Members.member_id
ORDER BY Members.member_name;

#=THREE TABLES JOINED=
SELECT
    Members.member_name,
    Books.title,
    Borrowings.borrow_date,
    Borrowings.return_date
FROM Borrowings
INNER JOIN Members
ON Borrowings.member_id = Members.member_id
INNER JOIN Books
ON Borrowings.book_id = Books.book_id
ORDER BY Borrowings.borrow_date DESC;