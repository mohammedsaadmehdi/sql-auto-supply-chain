# Automotive Supply Chain Logistics Analysis (SQL)

## Project Overview
This project utilizes a normalized relational database to track electric vehicle (EV) components, supplier reliability, and warehouse inventory. The goal is to identify supply chain bottlenecks and optimize procurement costs using advanced SQL.

## Database Schema
The database consists of 4 tables:
* `suppliers`: Vendor details and quality ratings.
* `parts`: EV components, categories, and unit costs.
* `inventory`: Warehouse stock levels and reorder thresholds.
* `shipments`: Tracking expected vs. actual arrival dates.

## Key Business Questions Answered
**1. Which suppliers are causing manufacturing bottlenecks?**
* **Method:** Used Common Table Expressions (CTEs) and date math (`actual_arrival - expected_arrival`) to calculate average delivery delays.
* **Output:** <img width="1686" height="210" alt="b3023bfb-683b-4b08-9deb-980d6013154d" src="https://github.com/user-attachments/assets/01320d20-cce7-4212-b13c-4e41b9d5582d" />

**2. How much capital is required to restock critical inventory?**
* **Method:** Utilized `JOIN`s and arithmetic operations to filter parts below safety thresholds and project total restocking costs.
* **Output:** <img width="1690" height="183" alt="e2144f1f-a288-4623-9d2e-66c6d625c95e" src="https://github.com/user-attachments/assets/83187702-c936-490c-96e8-b8023134316a" />

**3. What are the most expensive part categories to procure?**
* **Method:** Applied the `RANK() OVER` window function to partition parts by category and rank them by unit cost.
* **Output:** <img width="1670" height="307" alt="96855050-f568-482f-a856-8252579f4aed" src="https://github.com/user-attachments/assets/cbefeb83-8c67-4bd9-a1fb-67546829a655" />

## Technical Skills Demonstrated
* **Database Design:** DDL (`CREATE TABLE`), Primary/Foreign Keys, Data Normalization.
* **Advanced SQL:** CTEs, Window Functions, Date/Time Functions, Grouped Aggregations, CASE Statements.
