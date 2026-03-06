# SQL Database Testing & Validation

![SQL](https://img.shields.io/badge/SQL-PostgreSQL-336791.svg)
![Database Testing](https://img.shields.io/badge/Testing-DB_Validation-gold.svg)

## 📌 Project Overview
This repository demonstrates advanced Database Quality Assurance techniques. It provides an automated setup for a mock relational database schema mimicking a simplified E-Commerce backend, along with complex analytical queries used specifically for data integrity validation and performance testing.

Testing databases directly ensures backend logic, constraints, relationships, and triggers function correctly before UI testing is implemented.

## 🏗️ Folder Structure
```
sql-database-testing/
├── scripts/
│   ├── 01_schema_setup.sql    # DDL: Tables, Constraints, Indexes, Types
│   └── 02_test_data_seed.sql  # DML: Mock data inserts for testing scenarios
├── queries/
│   ├── 01_complex_joins.sql          # Advanced JOINs testing relationships
│   ├── 02_data_validation.sql        # Constraint and aggregate testing
│   └── 03_performance_index_test.sql # Query execution plan analysis queries
└── README.md
```

## 🚀 Environment Requirements
- **RDBMS**: PostgreSQL 14+ or compatible (e.g., CockroachDB, YugabyteDB)
- **Client**: `psql` or any IDE (DBeaver, pgAdmin, DataGrip)

## ⚙️ Execution Instructions

1. **Clone the repository**:
   ```bash
   git clone https://github.com/talha10/sql-database-testing.git
   cd sql-database-testing
   ```

2. **Initialize Database** (Assuming you have a local postgres instance running on 5432):
   ```bash
   # Create a test database
   createdb -U postgres e_com_qa_test
   
   # Execute schema DDL
   psql -U postgres -d e_com_qa_test -f scripts/01_schema_setup.sql
   
   # Execute mock data DML
   psql -U postgres -d e_com_qa_test -f scripts/02_test_data_seed.sql
   ```

3. **Run Test/Validation Queries**:
   You can run the `.sql` files within the `queries/` folder using `psql` or copy-paste them into your SQL IDE to observe the validation outputs. For example:
   ```bash
   psql -U postgres -d e_com_qa_test -f queries/02_data_validation.sql
   ```

## 🧪 What is being tested?
- **Data Integrity**: Enforcing Foreign Key (FK) cascade operations and Primary Key (PK) uniqueness.
- **Business Logic Validations**: Aggregating `order_items` totals against overarching `orders` totals to verify exact matches without orphan records.
- **Constraints**: Checking that negative prices or zero-item orders violate checks.
- **Performance**: Validating that Queries filtering by `customer_email` or `created_at` timestamps utilize the correct B-Tree indexes using `EXPLAIN ANALYZE`.

---

## 👤 Author
**Talha Khan** | Senior Software Quality Assurance Engineer  
[LinkedIn](https://www.linkedin.com/in/talha-khan-khattak/) | *Ensure data consistency at the lowest tier.*
