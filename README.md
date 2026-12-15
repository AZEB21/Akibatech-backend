# Knowledge Base / Support Docs API

## 1. Project Overview

The Knowledge Base / Support Docs API is a relational database project built using PostgreSQL and raw SQL.

It provides a structured way to organize technical documentation, users, categories, and tags.

This project is part of the Phase 2 Week 1 Capstone.

## 2. Technologies Used

- PostgreSQL 19
- Python
- psycopg2-binary
- python-dotenv
- SQL
- Git and GitHub

## 3. Project Structure

```text
week-1-knowledge-base/
│
├── database/
│   ├── schema.sql
│   ├── seed.sql
│   ├── queries.sql
│   └── indexes.sql
│
├── scripts/
│   └── connect_db.py
│
├── docs/
│   ├── erd.png
│   └── .env.example
│
├── .gitignore
├── .env
├── requirements.txt
└── README.md
```

## 4. Database Design

The database contains five tables:

- users: Stores user information.
- documents: Stores technical documentation.
- categories: Organizes documents into categories.
- tags: Stores document keywords.
- document_tags: Connects documents and tags.

### Relationships

- One user can create many documents.
- One category can contain many documents.
- One document can have many tags.
- One tag can belong to many documents.

The many-to-many relationship between documents and tags is implemented through the document_tags junction table.

### Entity Relationship Diagram

![Database ERD](docs/erd.png)

## 5. Database Normalization

The database follows Third Normal Form (3NF).

- Each table has a primary key.
- Each column stores information about its table's entity.
- User, category, and tag information is not unnecessarily duplicated in documents.
- Many-to-many relationships are handled through a junction table.

## 6. Database Setup

### Prerequisites

- PostgreSQL installed.
- Python installed.
- Git installed.

### Step 1: Clone the repository

```bash
git clone YOUR_REPOSITORY_URL
cd week-1-knowledge-base
```

### Step 2: Create a virtual environment

```bash
python -m venv venv
```

Activate on Windows:

```powershell
.\venv\Scripts\Activate.ps1
```

### Step 3: Install dependencies

```bash
pip install -r requirements.txt
```

### Step 4: Configure environment variables

Create a `.env` file in the project root.

```env
DB_NAME=knowledge_base
DB_USER=postgres
DB_PASSWORD=your_password
DB_HOST=localhost
DB_PORT=5432
```

Never commit `.env` to GitHub.

### Step 5: Create the database

```sql
CREATE DATABASE knowledge_base;
```

### Step 6: Create database tables

```bash
psql -U postgres -d knowledge_base -f database/schema.sql
```

### Step 7: Insert sample data

```bash
psql -U postgres -d knowledge_base -f database/seed.sql
```

### Step 8: Add indexes

```bash
psql -U postgres -d knowledge_base -f database/indexes.sql
```

### Step 9: Execute analytical queries

```bash
psql -U postgres -d knowledge_base -f database/queries.sql
```

### Step 10: Run the Python script

```bash
python scripts/connect_db.py
```

## 7. Analytical SQL Queries

The project includes five analytical queries:

1. Count documents created by each user.
2. Count documents belonging to each category.
3. Identify the most frequently used tags.
4. Find users who created more than three documents.
5. Count tags associated with each document.

These queries demonstrate JOIN, GROUP BY, HAVING, COUNT, and ORDER BY.

## 8. Database Index Analysis

The project analyzes category-based document filtering.

```sql
EXPLAIN ANALYZE
SELECT *
FROM documents
WHERE category_id = 1;
```

Index created:

```sql
CREATE INDEX idx_documents_category_id
ON documents(category_id);
```

The index provides an additional access path for filtering documents by category.

Actual before-and-after EXPLAIN ANALYZE output and the observed execution-plan changes are documented here.

## 9. Security Considerations

- Database credentials are stored in `.env`.
- `.env` is excluded from Git.
- User passwords should be stored as secure password hashes.
- Foreign keys maintain relational integrity.

## 10. Future Improvements

- Django REST Framework integration.
- User authentication.
- Document search.
- Soft deletion.
- Automatic updated_at trigger.
- Pagination and filtering.

## 11. Author

Developed as part of the Phase 2 Capstone Project.
