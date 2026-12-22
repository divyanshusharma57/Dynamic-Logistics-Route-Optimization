# -*- coding: utf-8 -*-
"""
Created on Tue Dec  1 17:54:02 2026

@author: HP
"""

import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns
df = pd.read_csv("Dynamic_Logistics_Dataset.csv")
print("Dataset Shape:", df.shape)
print(df.head())
print(df.info())
print(df.describe())
# "Now we will check which traffic scenarios, districts, customer types, and routing outcomes are available in the dataset."
print("Unique Districts:")
print(df['next_node_district'].nunique())

print("\nDistrict Distribution:")
print(df['next_node_district'].value_counts())

print("\nTraffic Scenarios:")
print(df['traffic_scenario_type'].value_counts())

print("\nCustomer Types:")
print(df['next_node_type'].value_counts())

print("\nRouting Outcomes:")
print(df['routing_outcome_target'].value_counts())
plt.figure(figsize =(10,5))
sns.countplot(
    data = df,
 y ='traffic_scenario_type',
 order = df['traffic_scenario_type'].value_counts().index)
plt.title("Traffic Scenario Distribution")
plt.xlabel("Number of Records")
plt.ylabel("Traffic Scenario")
plt.tight_layout()
plt.show()
plt.figure(figsize=(8,5))
sns.countplot(data=df, x='next_node_type',
order=df['next_node_type'].value_counts().index)

plt.title("Customer Type Distribution")
plt.xlabel("Customer Type")
plt.ylabel("Number of Records")

plt.tight_layout()
plt.show()
plt.figure(figsize=(10, 5))
sns.countplot(
    data=df, 
    y='routing_outcome_target', 
    hue='routing_outcome_target',  # Links color to each category
    order=df['routing_outcome_target'].value_counts().index,
    palette='viridis',             # Try 'Set2', 'Blues_r', 'pastel', etc.
    legend=False                   # Hides the redundant legend
)
plt.title('Routing Outcome Distribution')
plt.xlabel('Number of Records')
plt.ylabel('Routing Outcome')
plt.tight_layout()
plt.show()  

traffic_cost = df.groupby('traffic_scenario_type')['step_operational_cost_cny'].mean()
print(traffic_cost.sort_values(ascending= False))
plt.figure(figsize=(12,6))
sns.barplot(
x = traffic_cost.sort_values(ascending = False).values,  
y = traffic_cost.sort_values(ascending = False).index) 
plt.title("Average Operational Cost by Traffic Scenario")
plt.xlabel("Average Operational Cost (CNY)")
plt.ylabel("Traffic Scenario")

plt.tight_layout()
plt.show()
traffic_speed = df.groupby("traffic_scenario_type")['dynamic_speed_kmh'].mean()
print(traffic_speed.sort_values())
plt.figure(figsize =(12,6))
sns.barplot(
    x= traffic_speed.sort_values().values,
    y= traffic_speed.sort_values().index,)   
plt.title("Average Vehicle Speed by Traffic Scenario")
plt.xlabel("Average Speed (KM/H)")
plt.ylabel("Traffic Scenario")

plt.tight_layout()
plt.show()                                              
traffic_time = df.groupby("traffic_scenario_type")["dynamic_travel_time_min"].mean()
print(traffic_time.sort_values(ascending =True))   
traffic_time_sorted = traffic_time.sort_values() 
plt.figure(figsize =(10,2))
sns.pointplot(
  x =traffic_time_sorted.sort_values().values,  
  y =traffic_time_sorted.sort_values().index,  
  color ="darkorange",
  markers ='o',
  linestyles='--'

    )
       
 
plt.title("Average Travel Time by Traffic Scenario",
          fontsize=16)

plt.xlabel("Average Travel Time (Minutes)")
plt.ylabel("Traffic Scenario")             
              
plt.figure(figsize =(12,6))
sns.boxplot(
data =df, 
x ='traffic_scenario_type',
y='disruption_severity_score',
hue ='traffic_scenario_type',
palette ='Set2',
legend =True
    )
plt.title("Disruption Severity by Traffic Scenario", fontsize=16)
plt.xlabel("Traffic Scenario")
plt.ylabel("Disruption Severity Score")

plt.xticks(rotation=30)
plt.tight_layout()
plt.show
severity = df.groupby('traffic_scenario_type')['disruption_severity_score'].mean()

print(severity.sort_values(ascending=False))
customer_demand = df.groupby('next_node_type')['package_demand_kg'].mean()
print(customer_demand.sort_values(ascending = False)) 
plt.figure(figsize=(10,6))

sns.violinplot(
    data=df,
    x='next_node_type',
    y='package_demand_kg',
    hue='next_node_type',
    palette='Set2',
    legend=False,
    inner='quartile'
)

plt.title("Package Demand Distribution by Customer Type",
          fontsize=16)

plt.xlabel("Customer Type")

plt.ylabel("Package Demand (KG)")

plt.tight_layout()
plt.show()





# Q14. Which Customer Type Has the Highest Average Operational Cost?




customer_cost = df.groupby('next_node_type')['step_operational_cost_cny'].mean()

print(customer_cost.sort_values(ascending=False))
customer_cost_sorted = customer_cost.sort_values()
plt.figure(figsize =(12,6))
plt.hlines(
y =customer_cost_sorted.index,
xmin=0,
   xmax=customer_cost_sorted.values,
    color='skyblue',
    linewidth=4
    )

plt.scatter(
    customer_cost_sorted.values,
    customer_cost_sorted.index,
    color='darkred',
    s=180,
    zorder=3
)

plt.title("Average Operational Cost by Customer Type", fontsize=16)

plt.xlabel("Average Operational Cost (CNY)")
plt.ylabel("Customer Type")

plt.grid(axis='x', linestyle='--', alpha=0.4)

plt.tight_layout()
plt.show()
# Q15. Which Customer Type Contributes the Highest Total Operational Cost?
total_customer_cost = df.groupby('next_node_type')['step_operational_cost_cny'].sum()
print(total_customer_cost.sort_values(ascending=False))
customer_percentage = (total_customer_cost / total_customer_cost.sum()) * 100

print(customer_percentage.sort_values(ascending=False))
plt.figure(figsize=(9,7))

plt.pie(
    total_customer_cost,
    labels=total_customer_cost.index,
    autopct='%1.1f%%',
    startangle=90,
    colors=sns.color_palette('Set2'),
    pctdistance=0.80,
    wedgeprops={'width':0.4, 'edgecolor':'white'}
)

plt.title("Total Operational Cost Contribution by Customer Type",
          fontsize=15)

plt.tight_layout()
plt.show() 


# Q16. Which Customer Type Has the Highest Average Travel Time?
 
customer_travel_time = df.groupby('next_node_type')['dynamic_travel_time_min'].mean()
print(customer_travel_time) 
plt.figure(figsize =(8,5))
sns.heatmap(
    customer_travel_time.to_frame(),
    annot= True,
    cmap='YlOrRd',
    fmt='.2f',
    linewidths=1

    
    )


plt.title("Average Travel Time by Customer Type", fontsize=15)
plt.xlabel("Travel Time")
plt.ylabel("Customer Type")

plt.tight_layout()
plt.show()





# Q17. Which Customer Type Experiences the Highest Delivery Delay?  



customer_outcome = pd.crosstab(
    df['next_node_type'],
    df['routing_outcome_target']
    ) 

print(customer_outcome)
customer_outcome_percentage = pd.crosstab(
    df['next_node_type'],
    df['routing_outcome_target'] ,
    normalize ='index'
    ) * 100
print(customer_outcome_percentage) 
customer_outcome_percentage.plot(
 kind ='bar',
 stacked = 'True',
 figsize =(11,6),
  colormap ='viridis'   
    
    )

plt.title("Routing Outcome Distribution by Customer Type")
plt.xlabel("Customer Type")
plt.ylabel("Percentage (%)")


plt.tight_layout()
plt.show()
demand_cost_corr = df['package_demand_kg'].corr(
    df['step_operational_cost_cny'])
print("Correlation", demand_cost_corr)
plt.figure(figsize=(9,5))

sns.scatterplot(
    data=df,
    x='package_demand_kg',
    y='step_operational_cost_cny',
    alpha=0.4
)

plt.title("Package Demand vs Operational Cost")
plt.xlabel("Package Demand (kg)")
plt.ylabel("Operational Cost (CNY)")
plt.show() 




# Q19: Does Traffic Congestion Affect Operational Cost?


traffic_operational_cost = df.groupby(
    'traffic_scenario_type'
)['step_operational_cost_cny'].mean()

print(traffic_operational_cost.sort_values(ascending=False))

plt.figure(figsize=(10,6))

traffic_operational_cost.sort_values().plot(
    kind='barh'
)

plt.title("Average Operational Cost by Traffic Scenario")
plt.xlabel("Average Operational Cost (CNY)")
plt.ylabel("Traffic Scenario")

plt.tight_layout()
plt.show()





# Q20: Does Route Distance Affect Operational Cost? 
 

route_dist_operational_cost_corr = df['base_distance_km'].corr(
   df['step_operational_cost_cny'])
print("Corr betw dist and op_cost",route_dist_operational_cost_corr) 
plt.figure(figsize=(9,5))

sns.scatterplot(
    data=df,
    x='base_distance_km',
    y='step_operational_cost_cny',
    alpha=0.4
)

plt.title("Route Distance vs Operational Cost")
plt.xlabel("Base Distance (km)")
plt.ylabel("Operational Cost (CNY)")

plt.show()  
 

# Does Fuel Consumption Rate Affect Operational Cost?  
fuel_cost_corr = df['fuel_consumption_rate_lph'].corr(
    df['step_operational_cost_cny']
    )

print("Fuel Consumption vs Operational Cost:", fuel_cost_corr)
plt.figure(figsize=(9,5))

sns.scatterplot(
    data=df,
    x='fuel_consumption_rate_lph',
    y='step_operational_cost_cny',
    alpha=0.4
)

plt.title("Fuel Consumption vs Operational Cost")
plt.xlabel("Fuel Consumption Rate (Litre/Hour)")
plt.ylabel("Operational Cost (CNY)") 

plt.show()  




# Q22: Does Disruption Severity Affect Operational Cost?





disruption_cost_corr = df['disruption_severity_score'].corr(
    df['step_operational_cost_cny']
)

print("Disruption Severity vs Operational Cost:", disruption_cost_corr)
plt.figure(figsize=(9,5))

sns.scatterplot(
    data=df,
    x='disruption_severity_score',
    y='step_operational_cost_cny',
    alpha=0.4
)

plt.title("Disruption Severity vs Operational Cost")
plt.xlabel("Disruption Severity Score")
plt.ylabel("Operational Cost (CNY)")

plt.show() 




# Q23: Does Service Duration Affect Operational Cost? 



service_cost_corr = df['service_duration_min'].corr(
    df['step_operational_cost_cny']
)

print("Service Duration vs Operational Cost:", service_cost_corr)

plt.figure(figsize=(10,6))
plt.figure(figsize=(9,5))

sns.scatterplot(
    data=df,
    x='service_duration_min',
    y='step_operational_cost_cny',
    alpha=0.4
)

plt.title("Service Duration vs Operational Cost")
plt.xlabel("Service Duration (Minutes)")
plt.ylabel("Operational Cost (CNY)")

plt.show()  





# Q24: Which Factors Have the Strongest Relationship with Operational Cost?  
cost_corr = df[[
    'base_distance_km',
    'fuel_consumption_rate_lph',
    'disruption_severity_score',
    'package_demand_kg',
    'service_duration_min',
    'dynamic_travel_time_min',
    'step_operational_cost_cny'
]].corr()

print(cost_corr['step_operational_cost_cny'].sort_values(ascending=False))  
plt.figure(figsize=(10,7))

sns.heatmap(
    cost_corr,
    annot=True,
    cmap='coolwarm',
    fmt='.2f'
)

plt.title("Correlation Heatmap of Operational Cost Factors")
plt.tight_layout()
plt.show()  



# Q25: Which Traffic Scenario Has the Highest Average Fuel Consumption?   

traffic_fuel = df.groupby(
    'traffic_scenario_type'
)['fuel_consumption_rate_lph'].mean()

print(traffic_fuel.sort_values(ascending=False))


plt.figure(figsize=(10,6))

traffic_fuel.sort_values().plot(kind='barh')

plt.title("Average Fuel Consumption by Traffic Scenario")
plt.xlabel("Fuel Consumption (Litre/Hour)")
plt.ylabel("Traffic Scenario")

plt.tight_layout()
plt.show()   





# Q26: Which Districts Have the Highest Average Operational Cost?
district_cost = df.groupby(
    'next_node_district'
)['step_operational_cost_cny'].mean()

print(district_cost.sort_values(ascending=False).head(10))   
plt.figure(figsize=(12,6)) 

top_10_districts = district_cost.sort_values(
    ascending=False
).head(10)

top_10_districts.sort_values().plot(kind='barh')

plt.title("Top 10 Districts by Average Operational Cost")
plt.xlabel("Average Operational Cost (CNY)")
plt.ylabel("District")

plt.tight_layout()
plt.show()   

district_failure = pd.crosstab(
    df['next_node_district'],
    df['routing_outcome_target'],
    normalize='index'
) * 100

failure_rate = district_failure[
    'Missed_Time_Window_Violation'
]

print(failure_rate.sort_values(ascending=False).head(10))  
top_10_failure = failure_rate.sort_values(
    ascending=False
).head(10)

plt.figure(figsize=(11,6))

top_10_failure.sort_values().plot(kind='barh')

plt.title("Top 10 Districts by Missed Time-Window Rate")
plt.xlabel("Missed Time-Window Rate (%)")
plt.ylabel("District")

plt.tight_layout()
plt.show() 









# Q28: Which Traffic Scenario Has the Highest Missed Time-Window Rate?
traffic_failure = pd.crosstab(
    df['traffic_scenario_type'],
    df['routing_outcome_target'],
    normalize='index'
) * 100

failure_by_traffic = traffic_failure[
    'Missed_Time_Window_Violation'
]

print(failure_by_traffic.sort_values(ascending=False))   
plt.figure(figsize=(11,6))

failure_by_traffic.sort_values().plot(
    kind='barh'
)

plt.title("Missed Time-Window Rate by Traffic Scenario")
plt.xlabel("Missed Time-Window Rate (%)")
plt.ylabel("Traffic Scenario")

plt.tight_layout()
plt.show()   







# Q29: Which Traffic Scenario Has the Highest Average Travel Time?  
traffic_travel_time = df.groupby(
    'traffic_scenario_type'
)['dynamic_travel_time_min'].mean()

print(traffic_travel_time.sort_values(ascending=False))


plt.figure(figsize=(11,6))

traffic_travel_time.sort_values().plot(
    kind='barh'
)

plt.title("Average Travel Time by Traffic Scenario")
plt.xlabel("Average Travel Time (Minutes)")
plt.ylabel("Traffic Scenario")

plt.tight_layout()
plt.show()    






# Q30: Which Factors Are Most Strongly Associated with Missed Time-Window Violations?  
df['missed_time_window'] = (
    df['routing_outcome_target'] == 'Missed_Time_Window_Violation'
).astype(int)
delay_corr = df[[
    'base_distance_km',
    'dynamic_travel_time_min',
    'disruption_severity_score',
    'fuel_consumption_rate_lph',
    'service_duration_min',
    'missed_time_window'
]].corr()

print(
    delay_corr['missed_time_window']
    .sort_values(ascending=False)
)   
delay_corr['missed_time_window'].drop('missed_time_window').sort_values().plot(
    kind='barh',
    figsize=(10, 5)
)

plt.title("Factors Associated with Missed Time-Window Violations")
plt.xlabel("Correlation")
plt.ylabel("Factors")
plt.tight_layout()
plt.show()














