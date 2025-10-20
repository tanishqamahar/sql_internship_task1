-- Insert sample data

-- Authors
INSERT INTO authors (name, country) VALUES
('Jane Austen', 'UK'),
('George Orwell', 'UK'),
('R.K. Narayan', 'India');

-- Books
INSERT INTO books (title, author_id, published_year, category, isbn) VALUES
('Pride and Prejudice', 1, 1813, 'Fiction', 'ISBN-111111'),
('1984', 2, 1949, 'Dystopian', 'ISBN-222222'),
('Malgudi Days', 3, 1943, 'Short Stories', 'ISBN-333333');

-- Members
INSERT INTO members (name, email, phone) VALUES
('Asha Gupta', 'asha@example.com', '9999000011'),
('Rahul Sharma', 'rahul@example.com', '9999000022');

-- Borrow records
INSERT INTO borrow_records (book_id, member_id, borrow_date, expected_return_date) VALUES
(1, 1, '2025-10-01', '2025-10-15'),
(2, 2, '2025-10-05', '2025-10-19');
