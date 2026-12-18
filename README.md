Library Management System Database in MySQL

Author: Abhinav Shylo | Course: BSc Data Science, AI, and Digital Business
This is a MySQL database for managing a library: books, authors, categories, members and borrowings. It was developed and tested in MySQL Workbench using the library_management database.

1. Project Objectives

• Design a database with five related tables
• Enforce data integrity with keys and constraints
• Execute CRUD operations, JOIN queries and aggregate queries
• Improve performance with indexing
• Back up the database and publish the project repository on GitHub

2. Database Design

[Insert ER diagram image: ER_Diagram.png]
Table	Columns	Constraints
Authors	author_id (PK), author_name	author_name NOT NULL
Categories	category_id (PK), category_name	category_name NOT NULL, UNIQUE
Books	book_id (PK), title, author_id (FK), category_id (FK), available_copies	CHECK (available_copies >= 0), default 0
Members	member_id (PK), member_name, email, phone	email NOT NULL, UNIQUE
Borrowings	borrowing_id (PK), book_id (FK), member_id (FK), borrow_date, return_date	CHECK (return_date IS NULL OR return_date >= borrow_date)
All primary key columns use the AUTO_INCREMENT attribute.
Relationships (all one-to-many)
• An author may be linked to more than one book.
• One category contains many books.
• A book may be recorded in more than one borrowing transaction.
• One member can borrow many times.
The Borrowings table links the books and the members. A NULL return_date indicates the book is still on loan.

3. Implementation

Table creation (example: Borrowings)
CREATE TABLE Borrowings (
    borrowing_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT NOT NULL,
    member_id INT NOT NULL,
    borrow_date DATE NOT NULL,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    CHECK (return_date IS NULL OR return_date >= borrow_date)
);
The other four tables follow the same pattern. The parent tables (Authors, Categories, Members) are created first, then Books and Borrowings.
Sample data
Table	Rows	Examples
Authors	5	George Orwell, J.K. Rowling, J.R.R. Tolkien
Categories	5	Fiction, Fantasy, Mystery, Horror, Science Fiction
Books	5	The Hobbit, Murder on the Orient Express, The Shining
Members	10	Lukas Schneider, Sophie Müller, Priya Menon
Borrowings	10	6 returned, 4 still on loan
CRUD
INSERT INTO Members (member_name, email, phone)
VALUES ('New Member', 'new.member@example.com', '+49 000 100 2011');

SELECT * FROM Books;

UPDATE Books SET available_copies = available_copies - 1 WHERE book_id = 1;

DELETE FROM Members WHERE member_id = 11;
JOIN: books with author and category
SELECT b.title, a.author_name, c.category_name
FROM Books b
JOIN Authors a ON b.author_id = a.author_id
JOIN Categories c ON b.category_id = c.category_id;
JOIN: books currently on loan
SELECT m.member_name, b.title, br.borrow_date
FROM Borrowings br
JOIN Members m ON br.member_id = m.member_id
JOIN Books b ON br.book_id = b.book_id
WHERE br.return_date IS NULL;
Aggregate: most borrowed books
SELECT b.title, COUNT(br.borrowing_id) AS times_borrowed
FROM Books b
JOIN Borrowings br ON b.book_id = br.book_id
GROUP BY b.title
ORDER BY times_borrowed DESC;
[Insert screenshots of the query results]

4. Indexing and Constraints

Index
CREATE INDEX idx_books_title ON Books(title);
Constraint tests
Test	Result
Book with a non-existent author_id	Rejected (foreign key error 1452)
Category name that already exists	Rejected (duplicate entry 1062)
Member with a duplicate email	Rejected (duplicate entry 1062)
Book with negative available_copies	Rejected (CHECK violation 3819)
Return date earlier than borrow date	Rejected (CHECK violation 3819)
Delete an author who still has books	Rejected (foreign key error 1451)

5. Backup and Restore

Backup
mysqldump -u root -p library_management > sql/library_backup.sql
Restore
mysql -u root -p -e "CREATE DATABASE library_restore;"
mysql -u root -p library_restore < sql/library_backup.sql

6. Repository Structure

Library-Management-MySQL/
├── README.md
├── sql/            (library_backup.sql, queries.sql)
├── diagrams/       (ER_Diagram.png, Library_Management_Model.mwb)
├── screenshots/
└── report/

7. Conclusion
The project delivers a working library database covering design, data entry, CRUD, JOINs, aggregates, indexing, constraint testing and backup. It could be extended with fines, reservations and staff accounts.