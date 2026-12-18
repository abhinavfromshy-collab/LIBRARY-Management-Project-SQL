USE library_management
SELECT * FROM Authors;

INSERT INTO Members (member_name, email, phone)
VALUES
('Test Member', 'lukas.schneider@example.com', '+49 000 100 9999');

INSERT INTO Authors (author_id, author_name)
VALUES (1, 'Test Author');

INSERT INTO Borrowings
(book_id, member_id, borrow_date, return_date)
VALUES
(999999, 1, '2026-12-10', NULL);

INSERT INTO Books
(title, author_id, category_id, available_copies)
VALUES
('Invalid Test Book', 1, 1, -5);

CHECK (available_copies >= 0)

INSERT INTO Borrowings
(book_id, member_id, borrow_date, return_date)
VALUES
(1, 1, '2026-12-15', '2026-12-10');
