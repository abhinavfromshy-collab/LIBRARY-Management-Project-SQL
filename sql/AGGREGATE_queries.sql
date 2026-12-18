SELECT COUNT(*) AS total_members
FROM Members;

SELECT SUM(available_copies) AS total_available_copies
FROM Books;

SELECT ROUND(AVG(available_copies), 2) AS average_copies
FROM Books;

SELECT
    MIN(available_copies) AS minimum_copies,
    MAX(available_copies) AS maximum_copies
FROM Books;

SELECT
    Categories.category_name,
    COUNT(Books.book_id) AS total_books
FROM Categories
INNER JOIN Books
ON Categories.category_id = Books.category_id
GROUP BY Categories.category_id, Categories.category_name
HAVING COUNT(Books.book_id) > 1;

SELECT
    Members.member_name,
    COUNT(Borrowings.borrowing_id) AS total_borrowings
FROM Members
LEFT JOIN Borrowings
ON Members.member_id = Borrowings.member_id
GROUP BY Members.member_id, Members.member_name
ORDER BY total_borrowings DESC;
