# E-Commerce Sales & Customer Payment Analysis (SQL)

## Project Overview
This project analyzes an e-commerce relational database (`customers`, `orders`, and `order_payments`) using SQL to understand revenue trends, customer purchasing behavior, payment preferences, and order value segmentation.

## Database Schema
The analysis uses three tables:
* **`customers`**: Customer IDs, zip code prefixes, cities, and states.
* **`orders`**: Order status and lifecycle timestamps (purchase, approval, carrier delivery, and customer delivery).
* **`order_payments`**: Payment methods, installment counts, payment sequences, and transaction values.

## Key Business Questions Answered
1. **Revenue & Order Metrics:** Calculated total revenue, average order value (AOV), total transactions, and canceled orders.
2. **Payment & Installment Trends:** Analyzed revenue across payment types (Credit Card, Voucher, etc.) and evaluated credit card installment patterns.
3. **Yearly Sales Performance:** Tracked annual revenue trends using order purchase timestamps.
4. **Geographic Revenue Distribution:** Identified the top 5 revenue-generating cities and analyzed customer distribution across states such as São Paulo (SP).
5. **Customer & Order Segmentation:**
   * Found registered customers with zero orders using `LEFT JOIN`.
   * Grouped customers by total spend (`0–1000` vs. `>1000`).
   * Categorized orders into **Low Value (`<= 100`)**, **Medium Value (`101–1000`)**, and **High Value (`> 1000`)** using `CASE` statements.

## SQL Skills Used
* Database & Table Creation (`DDL`) and Data Insertion (`DML`)
* `INNER JOIN` and `LEFT JOIN`
* Aggregations (`SUM`, `COUNT`, `AVG`, `MAX`) with `GROUP BY` and `HAVING`
* Subqueries and `CASE` statements
* Date extraction (`YEAR()`)
