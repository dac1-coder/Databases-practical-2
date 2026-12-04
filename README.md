# Narrative Nexus Database (PostgreSQL)

A PostgreSQL database for a fictional book publisher, Narrative Nexus, covering books, their print, e-book and audiobook editions, authors and narrators, and customer purchases.

*University of Kent, Computer Science. COMP5001, Mini-Practical 2 (2026-27).*

## What this project covers

The database was built from a logical model and set of constraints supplied for the module. The work had three parts:

1. **Data definition:** `CREATE TABLE` statements with primary keys, foreign keys, and null and domain constraints.
2. **Data population:** `INSERT` statements to load the provided sample data.
3. **Queries:** five `SELECT` queries, each answering a specific question about the data.

## Database design

| Table | Purpose |
|-------|---------|
| `Author_Narrator` | People who write or narrate books, with contact and agent details |
| `Book` | A book as a title: publisher, genre, synopsis, rating |
| `Book_Product` | A specific purchasable version of a book: ISBN, price, language, pages |
| `Print_Book` | Extra details for print products: format, dimensions, weight, stock |
| `E_Book` | Extra details for e-book products: file size, location, accessibility support |
| `Audio_Book` | Extra details for audiobook products: duration, file size, version type |
| `Book_Author` | Links authors to books, with advance fee and royalty rate |
| `Book_Narrator` | Links narrators to audiobook products, with hourly rate |
| `Customer` | Customer contact details |
| `Purchase` | An order placed by a customer on a date |
| `Purchase_Item` | The products in each order, with price paid and quantity |

### Design points

- **Subtype tables:** `Print_Book`, `E_Book` and `Audio_Book` use the same key as `Book_Product`, so each product can have format-specific details without lots of empty columns.
- **Composite primary keys:** `Book_Author`, `Book_Narrator` and `Purchase_Item` use two-column keys to link tables many-to-many.
- **Constraints:** `CHECK` constraints keep values sensible (e.g. ratings between 0 and 5, royalty rates between 0 and 100, positive prices), and `UNIQUE` is used on email addresses.
- **Defaults:** `Purchase_Date` defaults to the current date.
- **Re-runnable script:** the file begins with `DROP TABLE IF EXISTS` statements, ordered so that dependent tables are dropped first, so the whole script can be run repeatedly.

## The queries

| Query | What it returns |
|-------|-----------------|
| **3a** | ISBN, publication date, price, dimensions and weight for print books priced at £20 or more |
| **3b** | The number of e-books with screen reader support and their combined file size |
| **3c** | Each customer's contact details and the total number of items they have bought, including customers with no purchases (shown as 0) |
| **3d** | Every purchased item with the customer, book title, list price, price paid and the difference |
| **3e** | Audiobook versions with their narrator and hourly rate, plus the author's advance fee and royalty rate |

The queries use joins, `LEFT JOIN` with `COALESCE` so customers with no orders still appear, and aggregate functions (`COUNT`, `SUM`) with `GROUP BY`.

## Running the project

Requires access to a PostgreSQL server (this was developed on the University of Kent's Postgres system).

```
psql -h <host> -U <username> -d <database> -f practical2dac1.sql
```


## Files

- `practical2dac1.sql`: table creation, data population and all five queries
