# 🗄️ SQL – Dynamic Logistics & Smart Route Optimization Analysis

## 📌 Project Overview

This folder contains the SQL-based business analysis of the Dynamic Logistics & Smart Route Optimization project.

The project uses MySQL to analyze 100,000 logistics records and extract meaningful business insights related to transportation costs, traffic scenarios, delivery performance, fuel consumption, route efficiency, and operational risks.

SQL queries are designed to answer business questions, identify performance trends, and support data-driven decision-making in logistics operations.

---

## 🎯 Project Objectives

- Analyze logistics operations using SQL.
- Evaluate operational costs across different traffic scenarios.
- Identify districts with higher transportation costs.
- Analyze delivery delays and missed time-window violations.
- Understand customer-wise operational performance.
- Evaluate fuel consumption under different traffic conditions.
- Analyze route efficiency and delivery success rates.
- Identify high-risk routes and operational scenarios.
- Generate business recommendations using SQL analysis.

---

## 🛠️ Tools & Technologies

| Technology | Purpose |
|---|---|
| MySQL | Database management and SQL analysis |
| MySQL Workbench | SQL query execution |
| SQL | Data extraction and business analysis |
| CTEs | Organizing complex analytical queries |
| Window Functions | Ranking and advanced analysis |
| Aggregate Functions | Statistical calculations |
| CASE Statements | Conditional business analysis |

---

## 📂 Project Files

| File Name | Description |
|---|---|
| `Dynamic_Route_Optimization.sql` | Complete SQL business analysis queries |
| `README.md` | SQL project documentation |

**Database Name:** `Dynamic_Route_Analysis`

**Main Table:** `Routes`

---

## 📊 SQL Analysis Performed

### 1. Database & Data Exploration

- Create and select the project database.
- Count total logistics records.
- Identify unique logistics scenarios.
- Explore available traffic scenarios.
- Analyze customer type distribution.
- Examine routing outcome categories.

### 2. Traffic Scenario Analysis

- Average operational cost by traffic scenario.
- Identify the highest-cost traffic scenario.
- Average travel time under different traffic conditions.
- Identify traffic scenarios with the lowest vehicle speed.
- Analyze delivery delay percentages.
- Compare fuel consumption across traffic scenarios.

### 3. Operational Cost Analysis

- Calculate total operational cost.
- Calculate average operational cost.
- Identify the top 10 districts by average operational cost.
- Analyze customer-wise operational cost.
- Calculate customer contribution to total operational cost.
- Identify routes with the highest operational cost per kilometre.
- Compare additional costs under disrupted traffic conditions.

### 4. Customer & Delivery Analysis

- Analyze average package demand by customer type.
- Identify customer types with higher delivery violations.
- Calculate optimal on-time delivery percentages.
- Analyze customer-wise delivery performance.

### 5. Route Performance Analysis

- Analyze the relationship between route distance and travel time.
- Identify routes with consistent optimal on-time delivery.
- Identify routes with high travel times and operational costs.
- Evaluate route-wise cost per kilometre.

### 6. Delivery Risk Analysis

- Analyze missed time-window violations by traffic scenario.
- Identify districts with the highest missed delivery percentages.
- Calculate delivery risk by customer type and traffic scenario.
- Analyze the impact of disruption severity on delivery violations.
- Identify districts and traffic conditions requiring operational attention.

### 7. Advanced Business Analysis

- Identify package demand exceeding remaining vehicle capacity.
- Rank districts and traffic scenarios based on operational cost and delivery risk.
- Identify business opportunities to improve logistics efficiency.
- Generate business priority scores using ranking techniques.

---

## 💻 SQL Concepts Used

| SQL Concept | Application |
|---|---|
| SELECT | Retrieve required data |
| WHERE | Filter records |
| GROUP BY | Group logistics data |
| ORDER BY | Sort analytical results |
| HAVING | Filter grouped results |
| COUNT() | Count logistics operations |
| SUM() | Calculate total operational costs |
| AVG() | Calculate average values |
| ROUND() | Format numerical results |
| CASE WHEN | Conditional classification |
| Subqueries | Nested business calculations |
| CTEs | Simplify complex analytical queries |
| Window Functions | Ranking and analytical calculations |
| RANK() | Rank districts and traffic scenarios |
| NTILE() | Divide disruption severity into quartiles |
| CROSS JOIN | Compare scenario results with overall benchmarks |
| NULLIF() | Prevent division-by-zero errors |

---

## 🔍 Important Business Questions

The SQL analysis addresses questions such as:

1. What is the distribution of different routing outcomes?
2. How many deliveries are recorded in each district?
3. What is the total operational
