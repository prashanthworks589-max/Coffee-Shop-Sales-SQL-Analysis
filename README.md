# ☕ Coffee Shop Sales & Operations SQL Analysis

## 📌 Business Context & Objective
Drawing from my operational experience in quick-service retail (Starbucks & McDonald's), this project analyzes **149,116 transactions ($698,812.33 total revenue)** across three New York coffee shop locations to uncover peak staffing windows, store-level unit economics, and product demand patterns.

## 🛠️ Tools & SQL Concepts Used
* **Database:** SQLite (DB Browser for SQLite)
* **SQL Techniques:** Aggregations (`SUM`, `COUNT`, `ROUND`), Filtering & Grouping (`GROUP BY`, `ORDER BY`, `LIMIT`), Conditional Logic (`CASE WHEN`), Subqueries, Date/Time String Parsing (`SUBSTR`), Common Table Expressions (`WITH`), and Window Functions (`LAG`, `RANK() OVER PARTITION BY`).

## 📊 Key Analytical Findings
1. **Store Revenue vs. Basket Size:** **Hell's Kitchen** generated the highest overall revenue (**$236,511.17**), while **Lower Manhattan** achieved the highest Average Order Value (**$4.81** vs. $4.59 at Astoria), signaling stronger upsell/premium purchasing behavior per visit.
2. **Morning Rush Concentration:** Customer traffic peaks sharply between **8:00 AM and 10:59 AM** (led by 10:00 AM with 18,545 orders and $88,673.39 in revenue), dropping by nearly 50% at 11:00 AM.
3. **Store-Level Product Mix:** While *Barista Espresso* and *Brewed Chai Tea* rank #1 and #2 across all three stores, **Gourmet Brewed Coffee** breaks into the top 3 in Lower Manhattan, whereas **Hot Chocolate** holds the #3 spot in Hell's Kitchen and Astoria.

## 💡 Operational Recommendations
* **Peak Labor Scheduling:** Concentrate peak barista coverage from **7:30 AM – 11:00 AM** to protect order turnaround speed during the morning rush, shifting staff to prep and inventory tasks post-11:00 AM.
* **Localized Inventory & Promotions:** Prioritize gourmet brewed coffee stock and morning pastry bundles in Lower Manhattan, while promoting hot chocolate combos in Astoria and Hell's Kitchen.

## 🖥️ Sample Queries & Outputs

### 1. Top 3 Products per Store Location (Window Functions)
![Top Products per Store](Screenshot%202026-12-21%20152128.png)

### 2. Peak Rush Hours Analysis
![Peak Rush Hours](Screenshot%202026-12-21%20152222.png)

### 3. Month-over-Month (MoM) Revenue Growth Rate
![Month over Month Growth](Screenshot%202026-12-21%20152309.png)

## 📂 Repository Contents
* `coffee_shop_sales_analysis.SQl` — Complete SQL script containing all 8 business queries.
