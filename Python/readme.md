# 🐍 Python – Dynamic Logistics & Smart Route Optimization Analysis

## 📌 Project Overview

This folder contains the Python-based Exploratory Data Analysis (EDA) of the Dynamic Logistics & Smart Route Optimization project.

Python is used to analyze logistics operations, traffic scenarios, transportation costs, delivery performance, fuel consumption, package demand, and routing outcomes.

The analysis is performed using Python libraries such as Pandas, NumPy, Matplotlib, and Seaborn.

The main objective is to identify important business patterns, understand factors affecting operational costs, and evaluate logistics delivery performance through statistical analysis and data visualization.

---

## 🎯 Objectives

- Analyze different traffic scenarios and their impact on logistics.
- Evaluate operational costs across traffic conditions.
- Analyze vehicle speed and dynamic travel time.
- Understand package demand across customer types.
- Identify factors associated with transportation costs.
- Analyze fuel consumption and disruption severity.
- Evaluate missed delivery time-window violations.
- Identify districts with higher operational costs and delivery failures.
- Generate meaningful visualizations for business decision-making.

---

## 🛠️ Technologies & Libraries

| Technology | Purpose |
|---|---|
| Python | Programming and data analysis |
| Pandas | Data manipulation and aggregation |
| NumPy | Numerical computations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| Spyder IDE | Python development environment |

---

## 📂 Project Files

| File Name | Description |
|---|---|
| `Dynamic Logistics & Smart Route Optimization Analysis.py` | Complete Python analysis script |
| `README.md` | Python project documentation |

**Dataset:** The script uses `Dynamic_Logistics_Dataset.csv`, available in the main repository's Dataset folder.

---

## 📊 Analysis Performed

### 1. Data Loading & Exploration
- Load the logistics dataset using Pandas.
- Check dataset dimensions.
- Display sample records.
- Examine data types and statistical summaries.
- Identify unique districts, traffic scenarios, customer types, and routing outcomes.

### 2. Traffic Scenario Analysis
- Traffic scenario distribution.
- Average operational cost by traffic scenario.
- Average vehicle speed.
- Average dynamic travel time.
- Disruption severity analysis.

### 3. Customer & Package Demand Analysis
- Customer type distribution.
- Average package demand.
- Package demand distribution.
- Average operational cost by customer type.
- Total operational cost contribution by customer type.
- Average travel time by customer type.
- Routing outcomes by customer type.

### 4. Operational Cost Analysis
- Package demand vs operational cost.
- Traffic scenario vs operational cost.
- Route distance vs operational cost.
- Fuel consumption vs operational cost.
- Disruption severity vs operational cost.
- Service duration vs operational cost.
- Correlation analysis of operational cost factors.

### 5. Fuel Consumption Analysis
- Average fuel consumption across traffic scenarios.
- Relationship between fuel consumption and operational costs.

### 6. District-wise Analysis
- Top 10 districts by average operational cost.
- Top 10 districts by missed time-window violation rate.

### 7. Delivery Performance Analysis
- Missed time-window rate by traffic scenario.
- Average travel time by traffic scenario.
- Factors associated with missed time-window violations.

---

## 📈 Visualization Techniques

The project uses different visualization techniques to communicate analytical findings.

| Visualization | Purpose |
|---|---|
| Count Plot | Distribution of traffic scenarios and customer types |
| Bar Plot | Operational cost and vehicle speed comparison |
| Point Plot | Average travel time comparison |
| Box Plot | Disruption severity distribution |
| Violin Plot | Package demand distribution |
| Pie / Donut Chart | Customer-wise operational cost contribution |
| Heatmap | Correlation and travel time analysis |
| Scatter Plot | Relationship between operational cost and other variables |
| Stacked Bar Chart | Routing outcome distribution |
| Horizontal Bar Chart | District-wise performance analysis |

---

## 🔍 Key Business Questions

The Python analysis addresses the following business questions:

1. How are traffic scenarios distributed?
2. What is the distribution of customer types?
3. What are the different routing outcomes?
4. Which traffic scenario has the highest average operational cost?
5. Which traffic scenario has the lowest average vehicle speed?
6. Which traffic scenario has the highest average travel time?
7. How does disruption severity vary across traffic scenarios?
8. Which customer type has the highest average package demand?
9. Which customer type has the highest average operational cost?
10. Which customer type contributes the highest total operational cost?
11. Which customer type has the highest average travel time?
12. Which customer type experiences the highest delivery delay?
13. Is package demand associated with operational cost?
14. Does traffic congestion affect operational cost?
15. Does route distance affect operational cost?
16. Does fuel consumption affect operational cost?
17. Does disruption severity affect operational cost?
18. Does service duration affect operational cost?
19. Which factors have the strongest relationship with operational cost?
20. Which traffic scenario has the highest average fuel consumption?
21. Which districts have the highest average operational cost?
22. Which districts have the highest missed time-window violation rate?
23. Which traffic scenario has the highest missed time-window rate?
24. Which traffic scenario has the highest average travel time?
25. Which factors are most strongly associated with missed time-window violations?

---

## ⚙️ How to Run the Project

### Step 1: Install Python Libraries

Open your terminal or Anaconda Prompt and execute:

```bash
pip install pandas numpy matplotlib seaborn
```

### Step 2: Download the Project

Clone the GitHub repository:

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
```

### Step 3: Open the Python Script

Open the Python folder in Spyder IDE.

### Step 4: Configure Dataset Path

Make sure the dataset is available in your working directory or update the CSV file path in the script.

```python
df = pd.read_csv("Dynamic_Logistics_Dataset.csv")
```

### Step 5: Execute the Script

Run the Python script to perform data analysis and generate visualizations.

---

## 💡 Business Value

The analysis helps understand:

- Major factors influencing logistics operational costs.
- Impact of traffic disruptions on vehicle speed and travel time.
- Differences in customer-wise transportation expenses.
- Districts experiencing higher delivery challenges.
- Factors associated with missed delivery time windows.
- Opportunities for improving logistics planning and operational efficiency.

---

## 👨‍💻 Author

**Divyanshu Sharma**

B.Tech – Information Technology  
Goel Institute of Technology and Management  
Expected Graduation: 2027

**Career Interest:** Data Analytics | Data Science

---

## ⭐ Conclusion

This Python project demonstrates the application of Exploratory Data Analysis, statistical techniques, correlation analysis, and data visualization to understand complex logistics operations.

It converts raw logistics data into meaningful insights that can support better transportation planning, operational cost monitoring, and delivery performance evaluation.
