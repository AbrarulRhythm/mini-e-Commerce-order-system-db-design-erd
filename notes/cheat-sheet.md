# PostgreSQL Cheat Sheet (My Learning Notes)

## 1. Common `psql` Terminal Commands

| Command         | Description                                             |
| :-------------- | :------------------------------------------------------ |
| `\l`            | List all databases                                      |
| `\c db_name`    | Connect to a specific database                          |
| `\dt`           | List all tables in the current database                 |
| `\d table_name` | Inspect columns, data types, and constraints of a table |
| `\q`            | Quit `psql`                                             |

---

## 2. Important Data Types

- `SERIAL` — Auto-incrementing integer (commonly used for Primary Keys)
- `VARCHAR(n)` — Variable-length text with a character limit (e.g., name, email)
- `TEXT` — Unlimited-length text (e.g., address, post content)
- `INTEGER` — Standard whole number (e.g., age, stock quantity)
- `NUMERIC(10, 2)` — Exact decimal numbers for prices or money (10 total digits, 2 decimal places)
- `BOOLEAN` — `TRUE` or `FALSE`
- `TIMESTAMP` — Date and time combined

---

## 3. Common Constraints

- `PRIMARY KEY` — Uniquely identifies each row (`UNIQUE` + `NOT NULL`)
- `FOREIGN KEY` — Links a column to the `PRIMARY KEY` of another table
- `NOT NULL` — Prevents the column from being left empty
- `UNIQUE` — Prevents duplicate values in a column (e.g., `email`)
- `DEFAULT` — Sets an automatic value if none is provided (e.g., `DEFAULT CURRENT_TIMESTAMP`)
- `CHECK` — Enforces a specific condition on values (e.g., `CHECK (price > 0)`)

---

## 4. Relationship Rules (Quick Shortcuts)

- **One-to-One:** Add `UNIQUE` to the `FOREIGN KEY` column in the child table.
- **One-to-Many:** Place the `FOREIGN KEY` in the table on the "Many" side.
- **Many-to-Many:** Create a third junction (bridge) table holding the Primary Keys of both tables.

---

## 5. `ON DELETE` Options (Foreign Key)

- `ON DELETE CASCADE` — Deleting the parent row automatically deletes related child rows.
- `ON DELETE SET NULL` — Deleting the parent row sets the child's foreign key column to `NULL`.
- `ON DELETE RESTRICT` — Prevents deleting the parent row if related child rows still exist.

---

## 6. Quick SQL Reminders

- Always include a **`WHERE`** clause in `UPDATE` and `DELETE` queries, otherwise all rows in the table will be modified or deleted.
- Use **`IS NULL`** or **`IS NOT NULL`** to check for empty values—never `= NULL`.
- When dropping related tables, drop the **Child Table** first, then the **Parent Table**.
