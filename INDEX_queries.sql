CREATE INDEX idx_book_title
ON Books(title);

 SHOW INDEX FROM Books;
 
EXPLAIN
SELECT * FROM Books
WHERE title LIKE 'Harry%';