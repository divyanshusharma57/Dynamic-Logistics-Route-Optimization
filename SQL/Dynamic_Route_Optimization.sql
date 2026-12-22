CREATE DATABASE Dynamic_Route_Analysis; 
USE Dynamic_Route_Analysis;
-- 1. Create the new user (replace 'admin_user' and 'StrongPassword123!' with your own)
CREATE USER 'divyanshu'@'localhost' IDENTIFIED BY 'divyanshu123';

-- 2. Grant full admin privileges across all databases and tables
GRANT ALL PRIVILEGES ON *.* TO 'divyanshu'@'localhost' WITH GRANT OPTION;

-- 3. Reload the privilege tables so changes take effect immediately
FLUSH PRIVILEGES;
Select Count(*) from Routes;  
SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT scenario_id) AS Unique_Scenarios
FROM Routes;
Select Distinct traffic_scenario_type 
from Routes 
order by traffic_scenario_type;
Select next_node_type as Customer_Type,
Count(*) as Total_Deliveries 
from   Routes 
group by next_node_type 
Order By Total_Deliveries DESC; 

##What is the distribution of different routing outcomes in the logistics operations?

SELECT
    routing_outcome_target AS Routing_Outcome,
    COUNT(*) AS Total_Records,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM Routes),
        2
    ) AS Percentage
FROM Routes 
GROUP BY routing_outcome_target
ORDER BY Total_Records DESC;
 



##How many deliveries are recorded in each district?

SELECT
    next_node_district AS District_Name,
    COUNT(*) AS Total_Deliveries
FROM Routes 
GROUP BY next_node_district
ORDER BY Total_Deliveries DESC;  




##What is the total operational cost across all logistics operations?

SELECT
    COUNT(*) AS Total_Operations,
    ROUND(SUM(step_operational_cost_cny), 2) AS Total_Operational_Cost,
    ROUND(AVG(step_operational_cost_cny), 2) AS Average_Operational_Cost
FROM Routes;  




##What is the average operational cost for each traffic scenario?  


SELECT
    traffic_scenario_type AS Traffic_Scenario,
    COUNT(*) AS Total_Operations,
    ROUND(AVG(step_operational_cost_cny), 2) AS Average_Cost,
    ROUND(SUM(step_operational_cost_cny), 2) AS Total_Cost
FROM Routes
GROUP BY traffic_scenario_type
ORDER BY Average_Cost DESC;  









##Which traffic scenario has the highest average operational cost?  
SELECT
    traffic_scenario_type AS Traffic_Scenario,
    ROUND(AVG(step_operational_cost_cny), 2) AS Average_Cost
FROM Routes
GROUP BY traffic_scenario_type
ORDER BY Average_Cost DESC
LIMIT 1;






##Which 10 districts have the highest average operational costs?

SELECT
    next_node_district AS District_Name,
    COUNT(*) AS Total_Operations,
    ROUND(AVG(step_operational_cost_cny), 2) AS Average_Cost,
    ROUND(SUM(step_operational_cost_cny), 2) AS Total_Cost
FROM Routes
GROUP BY next_node_district
ORDER BY Average_Cost DESC
LIMIT 10;



##Q10. Customer Type-wise Operational Cost Analysis
SELECT
    next_node_type AS Customer_Type,

    COUNT(*) AS Total_Operations,

    ROUND(SUM(step_operational_cost_cny), 2)
    AS Total_Operational_Cost,

    ROUND(AVG(step_operational_cost_cny), 2)
    AS Average_Operational_Cost,

    ROUND(
        SUM(step_operational_cost_cny) * 100.0 /
        (SELECT SUM(step_operational_cost_cny)
         FROM Routes),
        2
    ) AS Cost_Percentage

FROM Routes

GROUP BY next_node_type

ORDER BY Total_Operational_Cost DESC;

##What is the average travel time under each traffic condition?  
Select traffic_scenario_type as Traffic_Scenario,
Count(*) as Total_operations,
round(Avg(dynamic_travel_time_min),2)
as Average_Travel_Time,
round(MAX(dynamic_travel_time_min),2)
from Routes
Group by traffic_scenario_type 
order by Average_Travel_Time  DESC ;

##Which traffic scenario has the lowest average vehicle speed?
Select  traffic_scenario_type as Traffic_Scenario,
Count(*) as Total_operations,
round(Avg(dynamic_speed_kmh),2)
as Average_Speed_kmh,
round(min(dynamic_speed_kmh),2) AS min_speed
from Routes
Group by traffic_scenario_type 
order by Average_Speed_Kmh  ASC; 
##Q14. Which traffic scenario has the highest delivery delay percentage?  
Select traffic_scenario_type as Traffic_Scenario,
Count(*) as Total_Operations, 
sum(
 CASE  
     WHEN routing_outcome_target = 
          'Delayed_Traffic_Congestion'
          THEN 1 
          ELSE 0
          END 
          ) AS Dealayed_Operations ,
          round(
          SUM(
             CASE 
                 When routing_outcome_target =
                 'Delayed_Traffic_Congestion'
                 Then 1
                 Else 0
                 End
          
          ) * 100.0 /Count(*),2
          ) as  Delay_Percentage 
        from Routes

GROUP BY traffic_scenario_type

ORDER BY Delay_Percentage DESC;  

##Q15. What is the relationship between base distance and dynamic travel time?  

Select  
  Case WHen base_distance_km <=5 Then '0-5 KM' 
   WHen base_distance_km <=10 Then '5-10 KM'
   WHen base_distance_km <=15 Then '10-15 KM'
   Else 'Above 15 KM'  
   End as Distance_Range,
   Count(*) as Total_Operations,
     ROUND(AVG(base_distance_km), 2)
        AS Average_Distance_KM,

    ROUND(AVG(dynamic_travel_time_min), 2)
        AS Average_Travel_Time,

    ROUND(AVG(dynamic_speed_kmh), 2)
        AS Average_Speed_KMH

FROM Routes 

GROUP BY Distance_Range

ORDER BY Average_Distance_KM;

##Q15. What percentage of deliveries are completed optimally and on time?

Select   count(*) as Total_Operations, 
Sum(
    Case 
        When routing_outcome_target ='Optimal_On_Time'
        Then 1 
		Else 0 
        END 
        ) as Optimal_Deliveries,
        round(
        Sum(
    Case 
        When routing_outcome_target ='Optimal_On_Time'
        Then 1 
		Else 0 
        END 
        ) * 100.0/Count(*),2
        ) as Optimal_Delivery_Percentage 
From Routes; 



##Q16. Which traffic condition has the highest missed time-window violations?  
SELECT  traffic_scenario_type AS Traffic_Scenario,

    COUNT(*) AS Total_Operations,

    SUM(
        CASE
            WHEN routing_outcome_target =
                 'Missed_Time_Window_Violation'
            THEN 1 ELSE 0
        END
    ) AS Missed_Time_Window, 
    
    ROUND(
        SUM(
            CASE
                WHEN routing_outcome_target =
                     'Missed_Time_Window_Violation'
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Violation_Percentage

FROM Routes
GROUP BY traffic_scenario_type
ORDER BY Violation_Percentage DESC;    

###Q17. Which customer type has the highest delivery violations? 
SELECT
    next_node_type AS Customer_Type,

    COUNT(*) AS Total_Operations,

    SUM(
        CASE
            WHEN routing_outcome_target IN (
                'Missed_Time_Window_Violation',
                'Delayed_Traffic_Congestion'
            )
            THEN 1 ELSE 0
        END
    ) AS Total_Violations,

    ROUND(
        SUM(
            CASE
                WHEN routing_outcome_target IN (
                    'Missed_Time_Window_Violation',
                    'Delayed_Traffic_Congestion'
                )
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Violation_Percentage

FROM Routes
GROUP BY next_node_type
ORDER BY Violation_Percentage DESC;  


##Q18. Which are the Top 10 districts with the highest missed delivery percentages?
SELECT  
      next_node_district as District_Name,
      Count(*)    as Total_Operations,
	  SUM(
          case 
              when   routing_outcome_target =
					'Missed_Time_Window_Violation'
                    Then 1 ELse 0
                    End
                   ) as Missed_Deliveries,
                   round(
                        Sum(
                        case  
                             When routing_outcome_target ='Missed_Time_Window_Violation'
                             Then  1 Else 0
                             End
                        )* 100.0/Count(*),2
				) as Missed_Delivery_Percentage 
  FROM Routes
GROUP BY next_node_district
ORDER BY Missed_Delivery_Percentage DESC
LIMIT 10;


###Q19. What is the average fuel consumption under different traffic conditions?

Select   traffic_scenario_type as Traffic_Scenario,
COUNT(*) AS Total_Operations,

    ROUND(
        AVG(fuel_consumption_rate_lph), 2
    ) AS Average_Fuel_Consumption,  
    ROUND(
        MAX(fuel_consumption_rate_lph), 2
    ) AS Maximum_Fuel_Consumption

FROM Routes
GROUP BY traffic_scenario_type
ORDER BY Average_Fuel_Consumption DESC;

##20. Which traffic condition has the highest average fuel consumption? 
SELECT
    traffic_scenario_type AS Traffic_Scenario,

    ROUND(
        AVG(fuel_consumption_rate_lph), 2
    ) AS Average_Fuel_Consumption_LPH,

    ROUND(
        MAX(fuel_consumption_rate_lph), 2
    ) AS Maximum_Fuel_Consumption_LPH

FROM Routes
GROUP BY traffic_scenario_type
ORDER BY Average_Fuel_Consumption_LPH DESC
LIMIT 1;

##Q23. What is the average package demand for each customer type?
SELECT
    next_node_type AS Customer_Type,

    COUNT(*) AS Total_Operations,

    ROUND(
        AVG(package_demand_kg), 2
    ) AS Average_Package_Demand_KG,

    ROUND(
        SUM(package_demand_kg), 2
    ) AS Total_Package_Demand_KG

FROM Routes
GROUP BY next_node_type
ORDER BY Average_Package_Demand_KG DESC; 


##Q21. Which routes have the highest operational cost per kilometre?
    Select
    current_node_id AS Starting_Node,
    next_node_id AS Destination_Node,

    COUNT(*) AS Total_Operations,

    ROUND(AVG(base_distance_km), 2) AS Average_Distance_KM,

    ROUND(AVG(step_operational_cost_cny), 2)
        AS Average_Operational_Cost,

    ROUND(
        SUM(step_operational_cost_cny) /
        NULLIF(SUM(base_distance_km), 0),
        2
    ) AS Cost_Per_KM

FROM  Routes

GROUP BY
    current_node_id,
    next_node_id

HAVING COUNT(*) >= 10

ORDER BY Cost_Per_KM DESC

LIMIT 10;  


##Q22. Which routes consistently achieve optimal on-time delivery performance?
Select  
      current_node_id as Starting_Node,
      next_node_id as Destination_Node,
	  count(*)   as Total_Operations,
      SUM(
          case  
               when routing_outcome_target = 'Optimal_On_Time'
               Then 1 Else 0
               End
      ) as Optimal_Deliveries,
      
	 round(
         SUM(
          case  
               when routing_outcome_target = 'Optimal_On_Time'
               Then 1 Else 0
               End
      ) * 100.0/ Count(*),2 
      
     )as Optimal_Delivery_Percentage   
     From Routes 
     group by  current_node_id,
     next_node_id
     Having Count(*) >=10
     Order by Optimal_Delivery_Percentage  desc,
              Total_operations DEsc
	Limit 10; 
    
    
    ##Q23. Which districts have high operational costs but poor delivery success rates?
   SELECT
    next_node_district AS District_Name,

    COUNT(*) AS Total_Operations,

    ROUND(
        AVG(step_operational_cost_cny), 2
    ) AS Average_Operational_Cost,

    SUM(
        CASE
            WHEN routing_outcome_target = 'Optimal_On_Time'
            THEN 1 ELSE 0
        END
    ) AS Optimal_Deliveries,

    ROUND(
        SUM(
            CASE
                WHEN routing_outcome_target = 'Optimal_On_Time'
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS On_Time_Success_Percentage

FROM Routes

GROUP BY next_node_district

HAVING COUNT(*) >= 100

ORDER BY
    Average_Operational_Cost DESC,
    On_Time_Success_Percentage ASC

LIMIT 10; 


##Q24. How much additional operational cost is associated with disrupted traffic compared with normal traffic?
WITH normal_cost AS (
    SELECT
        AVG(step_operational_cost_cny) AS avg_normal_cost
    FROM Routes
    WHERE traffic_scenario_type = 'Normal_Elevated_Flow'
)

SELECT
    l.traffic_scenario_type AS Traffic_Scenario,
    COUNT(*) AS Total_Operations,

    ROUND(AVG(l.step_operational_cost_cny), 2)
        AS Average_Operational_Cost,

    ROUND(
        AVG(l.step_operational_cost_cny) - n.avg_normal_cost,
        2
    ) AS Additional_Cost_vs_Normal,

    ROUND(
        (AVG(l.step_operational_cost_cny) - n.avg_normal_cost)
        * 100.0 / NULLIF(n.avg_normal_cost, 0),
        2
    ) AS Cost_Increase_Percentage

FROM Routes l
CROSS JOIN normal_cost n

GROUP BY
    l.traffic_scenario_type,
    n.avg_normal_cost

ORDER BY Cost_Increase_Percentage DESC; 
##Q25. Which combinations of traffic conditions and customer types create the highest delivery risk?
Select    traffic_scenario_type as Traffic_Scenario,
next_node_type as Customer_Type,
Count(*) as Total_Operations,
Sum(
Case  When routing_outcome_target IN(
'Missed_Time_Window_Violation',
                'Delayed_Traffic_Congestion'
            )
            THEN 1
            ELSE 0
        END
    ) AS Risky_Deliveries,
     ROUND(
        SUM(
            CASE
                WHEN routing_outcome_target IN (
                    'Missed_Time_Window_Violation',
                    'Delayed_Traffic_Congestion'
                )
                THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS Delivery_Risk_Percentage

FROM Routes

GROUP BY
    traffic_scenario_type,
    next_node_type

HAVING COUNT(*) >= 100

ORDER BY Delivery_Risk_Percentage DESC;
    
 ###Q26. Which routes have both high travel times and high operational costs?
 WITH route_analysis AS (
    SELECT
        current_node_id AS Starting_Node,
        next_node_id AS Destination_Node,

        COUNT(*) AS Total_Operations,

        ROUND(AVG(dynamic_travel_time_min), 2)
            AS Average_Travel_Time,

        ROUND(AVG(step_operational_cost_cny), 2)
            AS Average_Operational_Cost

    FROM Routes

    GROUP BY
        current_node_id,
        next_node_id

    HAVING COUNT(*) >= 10
),

overall_average AS (
    SELECT
        AVG(dynamic_travel_time_min) AS Overall_Travel_Time,
        AVG(step_operational_cost_cny) AS Overall_Operational_Cost
    FROM Routes
)

SELECT
    r.Starting_Node,
    r.Destination_Node,
    r.Total_Operations,
    r.Average_Travel_Time,
    r.Average_Operational_Cost

FROM route_analysis r
CROSS JOIN overall_average o

WHERE
    r.Average_Travel_Time > o.Overall_Travel_Time
    AND
    r.Average_Operational_Cost > o.Overall_Operational_Cost

ORDER BY
    r.Average_Operational_Cost DESC,
    r.Average_Travel_Time DESC

LIMIT 10;

###Q27. How does disruption severity influence the probability of delivery violations 
WITH severity_groups AS (
    SELECT
        disruption_severity_score,
        routing_outcome_target,

        NTILE(4) OVER (
            ORDER BY disruption_severity_score
        ) AS Severity_Quartile

    FROM Routes
),

risk_analysis AS (
    SELECT
        Severity_Quartile,
        COUNT(*) AS Total_Operations,

        SUM(
            CASE
                WHEN routing_outcome_target IN (
                    'Missed_Time_Window_Violation',
                    'Delayed_Traffic_Congestion'
                )
                THEN 1
                ELSE 0
            END
        ) AS Delivery_Violations

    FROM severity_groups
    GROUP BY Severity_Quartile
)

SELECT
    Severity_Quartile,
    Total_Operations,
    Delivery_Violations,

    ROUND(
        Delivery_Violations * 100.0 / Total_Operations,
        2
    ) AS Violation_Percentage

FROM risk_analysis
ORDER BY Severity_Quartile;



###Q28. Which operations have package demand exceeding the remaining vehicle capacity?
WITH capacity_analysis AS (
    SELECT
        scenario_id,
        current_node_id,
        next_node_id,
        next_node_district,
        package_demand_kg,
        vehicle_capacity_remaining_kg,

        CASE
            WHEN package_demand_kg > vehicle_capacity_remaining_kg
            THEN 'Capacity Risk'

            ELSE 'Capacity Available'
        END AS Capacity_Status

    FROM Routes
),

capacity_summary AS (
    SELECT
        Capacity_Status,
        COUNT(*) AS Total_Operations,

        ROUND(
            AVG(package_demand_kg), 2
        ) AS Average_Demand_KG,

        ROUND(
            AVG(vehicle_capacity_remaining_kg), 2
        ) AS Average_Remaining_Capacity_KG

    FROM capacity_analysis
    GROUP BY Capacity_Status
)

SELECT
    Capacity_Status,
    Total_Operations,
    Average_Demand_KG,
    Average_Remaining_Capacity_KG,

    ROUND(
        Total_Operations * 100.0 /
        SUM(Total_Operations) OVER (),
        2
    ) AS Operations_Percentage

FROM capacity_summary
ORDER BY Total_Operations DESC;



####Q29. Which districts and traffic conditions should be prioritized based on cost and delivery risk?

WITH district_traffic_analysis AS (
    SELECT
        next_node_district AS District_Name,
        traffic_scenario_type AS Traffic_Scenario,

        COUNT(*) AS Total_Operations,

        ROUND(
            AVG(step_operational_cost_cny), 2
        ) AS Average_Operational_Cost,

        ROUND(
            SUM(
                CASE
                    WHEN routing_outcome_target IN (
                        'Missed_Time_Window_Violation',
                        'Delayed_Traffic_Congestion'
                    )
                    THEN 1
                    ELSE 0
                END
            ) * 100.0 / COUNT(*),
            2
        ) AS Delivery_Risk_Percentage

    FROM Routes

    GROUP BY
        next_node_district,
        traffic_scenario_type

    HAVING COUNT(*) >= 50
),

priority_ranking AS (
    SELECT
        *,

        RANK() OVER (
            ORDER BY Average_Operational_Cost DESC
        ) AS Cost_Rank,

        RANK() OVER (
            ORDER BY Delivery_Risk_Percentage DESC
        ) AS Risk_Rank

    FROM district_traffic_analysis
),

final_priority AS (
    SELECT
        *,

        (Cost_Rank + Risk_Rank) AS Priority_Score

    FROM priority_ranking
)

SELECT
    District_Name,
    Traffic_Scenario,
    Total_Operations,
    Average_Operational_Cost,
    Delivery_Risk_Percentage,
    Cost_Rank,
    Risk_Rank,
    Priority_Score

FROM final_priority

ORDER BY Priority_Score ASC

LIMIT 15; 
##Q30. What are the top 10 business opportunities to improve logistics efficiency?
WITH scenario_analysis AS (
    SELECT
        traffic_scenario_type AS Traffic_Scenario,

        COUNT(*) AS Total_Operations,

        ROUND(
            AVG(step_operational_cost_cny), 2
        ) AS Average_Operational_Cost,

        ROUND(
            AVG(dynamic_travel_time_min), 2
        ) AS Average_Travel_Time,

        ROUND(
            SUM(
                CASE
                    WHEN routing_outcome_target IN (
                        'Missed_Time_Window_Violation',
                        'Delayed_Traffic_Congestion'
                    )
                    THEN 1
                    ELSE 0
                END
            ) * 100.0 / COUNT(*),
            2
        ) AS Delivery_Risk_Percentage

    FROM Routes

    GROUP BY traffic_scenario_type
),

scenario_ranking AS (
    SELECT
        *,

        RANK() OVER (
            ORDER BY Average_Operational_Cost DESC
        ) AS Cost_Rank,

        RANK() OVER (
            ORDER BY Average_Travel_Time DESC
        ) AS Travel_Time_Rank,

        RANK() OVER (
            ORDER BY Delivery_Risk_Percentage DESC
        ) AS Risk_Rank

    FROM scenario_analysis
),

business_opportunities AS (
    SELECT
        *,

        Cost_Rank + Travel_Time_Rank + Risk_Rank
            AS Business_Priority_Score

    FROM scenario_ranking
)

SELECT
    Traffic_Scenario,
    Total_Operations,
    Average_Operational_Cost,
    Average_Travel_Time,
    Delivery_Risk_Percentage,
    Cost_Rank,
    Travel_Time_Rank,
    Risk_Rank,
    Business_Priority_Score,

    CASE
        WHEN Business_Priority_Score <= 6
            THEN 'Critical Improvement Opportunity'

        WHEN Business_Priority_Score <= 10
            THEN 'High Improvement Opportunity'

        ELSE 'Moderate Improvement Opportunity'
    END AS Business_Recommendation

FROM business_opportunities

ORDER BY Business_Priority_Score ASC;