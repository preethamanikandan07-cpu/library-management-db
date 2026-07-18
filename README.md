# 📚 Library Management Database

A simple MySQL database schema for managing a library system — including books, authors, members, and borrowing records.

## 🗂️ Database Structure

| Table            | Description                                      |
|-------------------|--------------------------------------------------|
| `authors`         | Stores author details (name, nationality)         |
| `books`           | Stores book info, linked to authors, tracks copies|
| `members`         | Stores library member details                     |
| `borrow_records`  | Tracks which member borrowed which book, and when |

### Entity Relationships
- One **author** can write many **books**
- One **member** can borrow many **books** (tracked via `borrow_records`)
- Each **book** tracks `total_copies` and `available_copies`

## 🚀 Getting Started

### Prerequisites
- [MySQL](https://dev.mysql.com/downloads/) or [MariaDB](https://mariadb.org/download/) installed
- A MySQL client (MySQL Workbench, DBeaver, or the command line)

### Installation

1. Clone this repository
   ```bash
   git clone https://github.com/preethamanikandan07-cpu/library-management-db.git
   cd library-management-db
   ```

2. Run the SQL script

   Using the MySQL command line:
   ```bash
   mysql -u root -p < library_management.sql
   ```

   Or open `library_management.sql` in MySQL Workbench / DBeaver and execute it.

3. Verify the database was created
   ```sql
   USE library_management;
   SHOW TABLES;
   ```

## 🧪 Example Queries

**Find all available books:**
```sql
SELECT title, available_copies FROM books WHERE available_copies > 0;
```

**Find books currently borrowed by a member:**
```sql
SELECT b.title, br.borrow_date, br.due_date
FROM borrow_records br
JOIN books b ON br.book_id = b.book_id
WHERE br.member_id = 1 AND br.return_date IS NULL;
```

**Find overdue books:**
```sql
SELECT m.first_name, m.last_name, b.title, br.due_date
FROM borrow_records br
JOIN members m ON br.member_id = m.member_id
JOIN books b ON br.book_id = b.book_id
WHERE br.due_date < CURRENT_DATE AND br.return_date IS NULL;
```

## 🔮 Future Improvements
- Add fine calculation for overdue books
- Add a book reservation system
- Add stored procedures for borrowing/returning books
- Add role-based access (admin/librarian/member)


## 🤝 Contributing
Contributions, issues, and feature requests are welcome. Feel free to open a pull request or issue.




*--Built by Preetha Manikandan as part of a SQL internship project.*
