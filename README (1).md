# Library Management System (PostgreSQL Project)

## Project Overview
This is a simple Library Management System created in PostgreSQL using **pgAdmin**.  
It shows how to design a small database with tables, relationships, constraints, and an ER diagram.  

The system includes:
- **Authors** → who wrote the books
- **Books** → details of the books
- **Members** → people who borrow books
- **Borrow Records** → transactions of borrowing and returning

This project demonstrates **primary keys, foreign keys, normalization, and constraints**.

---

## Steps I Followed in pgAdmin

### 1. Create the Database
1. Open **pgAdmin 4** and connect to your server.
2. Right-click **Databases → Create → Database**.
3. Name it `library_db` and click Save.

### 2. Create Tables
Open **Query Tool** for `library_db` and run the SQL from `library_schema.sql`.  
This creates the four tables with constraints.

### 3. Insert Sample Data
Run the script in `sample_data.sql` to add a few authors, books, members, and borrow records.

### 4. Test Queries
Some examples to check the data:
```sql
-- Books with their authors
SELECT b.title, a.name AS author
FROM books b
JOIN authors a ON b.author_id = a.author_id;

-- Who borrowed which book
SELECT m.name AS member, b.title AS book, br.borrow_date, br.expected_return_date
FROM borrow_records br
JOIN members m ON br.member_id = m.member_id
JOIN books b ON br.book_id = b.book_id;

-- Number of books per author
SELECT a.name AS author, COUNT(b.book_id) AS total_books
FROM authors a
LEFT JOIN books b ON a.author_id = b.author_id
GROUP BY a.name;
```

### 5. Generate ER Diagram
- In pgAdmin: Right-click **Schemas → public → ERD Tool** → select tables → Export as PNG.  
- Or use **dbdiagram.io** with the schema provided.

---

## ER Diagram
See `er_diagram.png` in this folder. It shows:  
- One Author → Many Books  
- One Member → Many Borrow Records  
- One Book → Many Borrow Records  

---

## Why This Design?
- Data is separated into logical tables → avoids duplication.  
- **Primary keys** uniquely identify each record.  
- **Foreign keys** maintain relationships between tables.  
- **Constraints** ensure data validity.  
- Design follows **3rd Normal Form (3NF)**.  

---

## Files Included
- `library_schema.sql` → schema with CREATE TABLE statements  
- `sample_data.sql` → sample INSERT statements  
- `er_diagram.png` → ER diagram of schema  
- `README.md` → this file (steps + explanation)  

---

## How to Submit
1. Upload these files to a GitHub repository.  
2. Share the repository link.  
