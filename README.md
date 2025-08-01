
# 📊 SQL Orders Dataset Analysis

## 📁 Overview

This project showcases a collection of essential **SQL queries** performed on a simulated **Orders** dataset. It is designed to demonstrate foundational SQL skills such as aggregation, string manipulation, date functions, and conditional logic, making it an ideal practice set for beginners and aspiring data analysts.

## 🧾 Table Structure

The dataset includes a single table `Orders` with the following columns:

| Column        | Data Type      | Description                    |
|---------------|----------------|--------------------------------|
| `OrderID`     | INT            | Unique identifier for each order |
| `CustomerName`| VARCHAR(50)    | Name of the customer            |
| `Product`     | VARCHAR(50)    | Product name                    |
| `Quantity`    | INT            | Quantity of product ordered     |
| `Price`       | DECIMAL(8,2)   | Price of one unit of the product|
| `OrderDate`   | DATE           | Date when the order was placed  |

## 📌 Key SQL Queries Included

- 📦 **Total Revenue Calculation**  
- 💰 **Average Price of Products**
- 🧮 **Total Number of Orders**
- 📈 **Maximum & Minimum Quantities**
- 👥 **Customer-wise Order Summaries**
- 🔤 **String Functions** (UPPER, LENGTH, SUBSTRING, REPLACE, CONCAT)
- 📅 **Date Functions** (NOW, AGE, EXTRACT)
- 📂 **Conditional Logic** with `CASE` and `COALESCE`

## 💻 How to Run

1. Ensure you have a working SQL environment (e.g., **PostgreSQL**, **MySQL**, or **SQLite**).
2. Copy and execute the SQL statements in your SQL IDE or console.
3. Review the outputs of each query to understand its purpose and result.

## 🧪 Sample Use-Cases Demonstrated

- 🧾 **Sales analysis** for total revenue and average product price.
- 👤 **Customer engagement** with product quantities ordered.
- ⏱️ **Order tracking** through age and placement date.
- 🧠 **Data cleaning** by handling null values using `COALESCE`.

## 📌 Sample Query Example

```sql
-- Q1. Calculate the total revenue generated
SELECT SUM(Quantity * Price) AS TotalRevenue
FROM Orders;
```

## 📷 Screenshots

You can view visual representations of this SQL project and the query results in action on my **[LinkedIn profile](https://www.linkedin.com/in/deepakpatil-23772b252/)**.

## 📂 Project Structure

```
SQL_Orders_Analysis/
├── SQL_for_GITHUB.sql   # Contains the table, data, and SQL queries
└── README.md            # Project documentation
```

## 🔧 Future Enhancements

- Connect this dataset to **Power BI** or **Tableau** for dynamic dashboards.
- Add **stored procedures** and **views** for modularity.
- Implement **joins** with customer/product reference tables.

## 👨‍💻 Author

Made with ❤️ by **Deepak**  
🔗 [GitHub](https://github.com/deepakp2410) • [LinkedIn](https://www.linkedin.com/in/deepakpatil-23772b252/) • [Portfolio](https://deepakpatilportfolio.super.site)

## 📜 License

This project is open-source and free to use under the **MIT License**.
