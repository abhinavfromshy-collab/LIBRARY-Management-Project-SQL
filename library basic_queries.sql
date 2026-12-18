USE Library_management;

SELECT * FROM Borrowings;

USE library_management;
INSERT INTO Members (member_name, email, phone)
VALUES ('Thomas Richter', 'thomas.richter.test@example.com',
        '+49 000 100 2020');
        
SELECT * FROM Members
WHERE email = 'thomas.richter.test@example.com';

UPDATE Members
SET phone = '+49 000 100 3030'
WHERE email = 'thomas.richter.test@example.com';

SELECT * FROM Members
WHERE email = 'thomas.richter.test@example.com';

DELETE FROM Members
WHERE email = 'thomas.richter.test@example.com';

SELECT * FROM Members
WHERE email = 'thomas.richter.test@example.com';

SELECT title, available_copies
FROM Books
WHERE available_copies > 5;

SELECT title, available_copies
FROM Books
WHERE available_copies BETWEEN 5 and 10;

SELECT title
FROM Books
ORDER BY title ASC;

SELECT title, available_copies
FROM Books
ORDER BY available_copies DESC;

SELECT * FROM Books
WHERE title LIKE '%Harry%';

SELECT * FROM Books
WHERE available_copies > 5
AND category_id = 2;

SELECT DISTINCT category_id
FROM Books;


