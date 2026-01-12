# Day 5 — LIMIT 🔢

This project explains how the **LIMIT** clause is used in real-world applications such as Instagram feeds and E-commerce product listings to control how much data is returned.

It is part of my **SQL learning series**, focused on practical SQL concepts used in tech jobs.

---

## 🎯 Topic

**LIMIT**

- Controls the number of rows returned by a query
- Commonly used with `ORDER BY`
- Essential for feeds, pagination, and dashboards

---

## 🛠 Tech Used

- SQL (SQLite / MySQL compatible)
- No frontend
- No backend
- Pure SQL queries

---

## 📸 Real-World Example 1 — Instagram

### 📋 Table: `posts`

```sql
CREATE TABLE posts (
  id INTEGER PRIMARY KEY,
  user_id INTEGER,
  likes INTEGER,
  created_at DATE
);
Sample Data
sql
Copy code
INSERT INTO posts (id, user_id, likes, created_at) VALUES
(1, 1, 50, '2024-01-01'),
(2, 2, 120, '2024-01-02'),
(3, 3, 30, '2024-01-03'),
(4, 1, 200, '2024-01-04'),
(5, 2, 90, '2024-01-05');
❌ Without LIMIT
sql
Copy code
SELECT *
FROM posts
ORDER BY created_at DESC;
Returns all rows, which is not realistic for a feed.

✅ Instagram Feed (Latest 3 Posts)
sql
Copy code
SELECT *
FROM posts
ORDER BY created_at DESC
LIMIT 3;
Loads only the content visible to the user.

✅ Explore Page (Top 2 Popular Posts)
sql
Copy code
SELECT *
FROM posts
ORDER BY likes DESC
LIMIT 2;
Used for trending or popular content.

🛒 Real-World Example 2 — E-commerce
📋 Table: products
sql
Copy code
CREATE TABLE products (
  id INTEGER PRIMARY KEY,
  product_name TEXT,
  price DECIMAL(10,2),
  rating DECIMAL(2,1)
);
Sample Data
sql
Copy code
INSERT INTO products VALUES
(1, 'Wireless Mouse', 25.99, 4.5),
(2, 'Mechanical Keyboard', 89.99, 4.8),
(3, 'Laptop Stand', 39.99, 4.2),
(4, 'USB Hub', 19.99, 4.0);
✅ Top-Rated Products
sql
Copy code
SELECT product_name, rating
FROM products
ORDER BY rating DESC
LIMIT 3;
Used for:

Featured products

Top recommendations

Homepage highlights

🧠 Key Takeaways
LIMIT controls how much data is returned

Always combine LIMIT with ORDER BY

Improves performance

Essential for pagination and feeds

▶️ How to Run
Open an online SQL editor (SQLite Online / DB Fiddle)

Paste the table creation queries

Insert sample data

Run the LIMIT queries

View results instantly

No setup required.

📸 Content Usage
This project is used for:

Instagram Reels

SQL learning series

Beginner SQL education

🎯 CTA: Save this

🚀 Series Recap
Day 1: What is SQL & why it matters

Day 2: SELECT vs SELECT *

Day 3: WHERE vs HAVING

Day 4: ORDER BY

✅ Day 5: LIMIT

Follow for the full SQL series 🚀


👤 Author
Your Name

GitHub: https://github.com/Yaganti-Spandana

Instagram: https://www.instagram.com/projios?igsh=Z2lwMXM0NW9vMjF1

Youtube:https://youtube.com/@yagantispandana0607?si=Fluy8umxeONIo5rx


Day 5 of SQL series 🚀
