# 🚚 Dynamic Logistics & Smart Route Optimization Analysis

## 📌 Project Overview

The **Dynamic Logistics & Smart Route Optimization Analysis** project focuses on analyzing logistics operations, transportation costs, traffic conditions, delivery performance, and route optimization.

The project uses Python, SQL, and Microsoft Excel to extract meaningful insights from 100,000 logistics records and identify factors affecting transportation efficiency and delivery outcomes.

The primary objective is to understand how different traffic scenarios, travel times, distances, fuel consumption, and package demands influence logistics operational costs and delivery performance.

---

## 🎯 Project Objectives

- Analyze logistics operational costs across different traffic scenarios.
- Identify factors affecting dynamic travel time and transportation speed.
- Evaluate delivery performance under different traffic conditions.
- Analyze package demand across different customer types.
- Identify the relationship between travel time, distance, fuel consumption, and operational cost.
- Understand missed delivery time-window violations.
- Develop an interactive Excel dashboard for business insights.

---

## 📂 Repository Structure

```text
Dynamic-Logistics-Route-Optimization/
│
├── Dataset/
│   ├── Dynamic_Logistics_Dataset.csv
│   └── README.md
│
├── Python/
│   ├── Dynamic Logistics & Smart Route Optimization.py
│   └── README.md
│
├── SQL/
│   ├── Dynamic_Route_Optimization.sql
│   └── README.md
│
├── Excel/
│   ├── Logistics_Dashboard.xlsx
│   └── README.md
│
├── Documentation/
│   └── Dynamic_Logistics_Project_Documentation.docx
│
└── README.md
```

---

## 📊 Dataset Information

| Description | Details |
|---|---|
| Dataset Name | Dynamic Logistics Dataset |
| Total Records | 100,000 |
| Total Columns | 22 |
| Unique Districts | 50 |
| Domain | Logistics & Transportation |
| File Format | CSV |

### Important Dataset Features

- `scenario_id`
- `step_id`
- `current_node_id`
- `next_node_id`
- `next_node_district`
- `traffic_scenario_type`
- `next_node_type`
- `package_demand_kg`
- `step_operational_cost_cny`
- `dynamic_travel_time_min`
- `dynamic_speed_kmh`
- `base_distance_km`
- `disruption_severity_score`
- `fuel_consumption_rate_lph`
- `service_duration_min`
- `routing_outcome_target`

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning, EDA and visualization |
| Pandas | Data manipulation and analysis |
| NumPy | Numerical computations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| SQL / MySQL | Business queries and data analysis |
| Microsoft Excel | Interactive dashboard and reporting |
| GitHub | Project version control and portfolio |

---

## 🐍 Python Analysis

Python was used to perform Exploratory Data Analysis (EDA) and identify important patterns in the logistics dataset.

### Analysis Performed

1. Data Loading and Inspection
2. Data Cleaning and Quality Checks
3. Traffic Scenario Analysis
4. Operational Cost Analysis
5. Dynamic Travel Time Analysis
6. Average Speed Analysis
7. Package Demand Analysis
8. District-wise Analysis
9. Distance and Cost Analysis
10. Fuel Consumption Analysis
11. Traffic Congestion Analysis
12. Routing Outcome Analysis

---

## 🗄️ SQL Analysis

SQL was used to answer business-related questions and extract meaningful insights from the logistics dataset.

### Key Business Analysis Areas

- Distribution of traffic scenarios.
- Average operational cost by traffic condition.
- District-wise logistics performance.
- Customer-type demand analysis.
- Transportation cost analysis.
- Delivery outcome analysis.
- Traffic congestion and travel time analysis.
- Fuel consumption and operational efficiency.

**SQL File:** `SQL/Dynamic_Route_Optimization.sql`

---

## 📈 Excel Dashboard

An interactive Excel dashboard was developed to present important logistics KPIs and analytical findings.

### Dashboard Features

- Key Performance Indicators (KPIs).
- Traffic scenario analysis.
- Operational cost analysis.
- Travel time analysis.
- Routing outcome analysis.
- District-wise analysis.
- Interactive slicers and filters.
- Charts and visual representations.

**Dashboard File:** `Excel/Logistics_Dashboard.xlsx`

---

## 🔍 Key Business Insights

### 1. Traffic Scenario Distribution

| Traffic Scenario | Records | Percentage |
|---|---:|---:|
| Normal | 44,832 | 44.83% |
| Morning | 22,081 | 22.08% |
| Evening | 16,047 | 16.05% |
| Expressway Accident | 10,033 | 10.03% |
| Plum Rain / Typhoon | 7,007 | 7.01% |

### 2. Average Operational Cost

| Traffic Scenario | Average Cost (CNY) |
|---|---:|
| Normal | 32.58 |
| Morning | 45.28 |
| Evening | 48.66 |
| Expressway Accident | 72.29 |
| Plum Rain / Typhoon | 65.45 |

### 3. Average Travel Time

| Traffic Scenario | Average Travel Time (Minutes) |
|---|---:|
| Normal | 13.41 |
| Morning | 24.07 |
| Evening | 25.93 |
| Plum Rain / Typhoon | 27.52 |
| Expressway Accident | 33.55 |

### 4. Important Correlations

| Variable | Correlation with Operational Cost |
|---|---:|
| Dynamic Travel Time | 0.966 |
| Base Distance | 0.813 |
| Disruption Severity | 0.520 |
| Fuel Consumption Rate | 0.457 |

---

## 💡 Business Recommendations

1. **Traffic Management:** Consider alternative routing strategies during accident-related congestion.
2. **Cost Optimization:** Monitor transportation costs under high-disruption conditions.
3. **Delivery Performance:** Prioritize better route planning for deliveries with strict time windows.
4. **Fuel Efficiency:** Monitor fuel consumption to identify opportunities for operational improvements.
5. **Demand Planning:** Use customer demand patterns to support better logistics planning.

---

## 📚 Project Documentation

Detailed project documentation is available in the `Documentation` folder.

It includes project information, analytical work, and supporting documentation.

---

## 👨‍💻 Author

**Divyanshu Sharma**

- B.Tech – Information Technology
- Goel Institute of Technology and Management
- Expected Graduation: 2027

### Areas of Interest
- Data Analytics
- Python
- SQL
- Microsoft Excel
- Power BI
- Data Science

---

## ⭐ Conclusion

This project demonstrates how data analytics can help understand logistics operations, identify cost-driving factors, evaluate delivery performance, and support data-driven business decisions.

By combining Python, SQL, and Excel, the project transforms raw logistics data into meaningful business insights.

**If you find this project useful, consider giving it a ⭐ on GitHub!**
