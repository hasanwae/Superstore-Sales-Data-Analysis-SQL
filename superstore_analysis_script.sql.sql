-- ***********************************************
-- PHASE 1: DATA CLEANING 
-- ***********************************************

SELECT * FROM superstore11 
WHERE "Order ID" IS NULL OR Sales IS NULL OR Profit IS NULL;

SELECT COUNT(*) AS Error_Rows
FROM superstore11 
WHERE Sales <= 0;

-- ***********************************************
-- PHASE 2: PROFITABILITY ANALYSIS
-- ***********************************************

WITH Profit_Categorization AS (
SELECT
	Category,
	Sales,
	Profit,
	CASE
		WHEN Profit > 100 THEN 'High Profit'
		WHEN Profit > 0 THEN 'Decent Profit'
		WHEN Profit < -100 THEN 'Critical Loss'
		ELSE 'Minor Loss'
	END AS Profit_Status
FROM
	superstore11
)
SELECT
	Profit_Status,
	COUNT(*) AS Total_Orders,
	SUM(Profit) AS Total_Net_Profit
FROM
	Profit_Categorization
GROUP BY
	Profit_Status
ORDER BY
	Total_Net_Profit DESC;

-- ***********************************************
-- PHASE 3: LOSS ANALYSIS 
-- ***********************************************

SELECT 
    Category,
    Count () AS Loss_Count,
    SUM(Profit) as Total_Loss
    FROM superstore11 
    where profit < -100
    GROUP BY Category 
    ORDER BY Total_Loss ASC;

-- ***********************************************
-- PHASE 4: VIP CUSTOMER ANALYSIS
-- ***********************************************

SELECT
	"Customer Name",
	COUNT("Order ID") AS Number_of_Orders,
	SUM(Sales) AS Total_Spent,
	SUM(Profit) AS Total_Profit_Contribution
FROM
	superstore11
GROUP BY
	"Customer Name"
HAVING
	Total_Profit_Contribution > 0
ORDER BY
	Total_Profit_Contribution DESC
LIMIT 10;

-- ************************************************************
-- PHASE 5: BUSINESS RECOMMENDATIONS (Final Insights)
-- ************************************************************

/* Based on the SQL analysis conducted, here are the key business recommendations:

1. LOSS MITIGATION (Furniture Category):
   - The Furniture category is the primary source of loss, totaling over $44,000 in negative profit. 
   - Recommendation: Review shipping costs and supplier contracts for Furniture to identify why margins are so low.

2. DISCOUNT POLICY REVIEW (Central Region):
   - The Central region shows a high average discount of 24%, which is significantly impacting profitability.
   - Recommendation: Implement a stricter discount cap in the Central region to protect profit margins.

3. CUSTOMER LOYALTY PROGRAM (VIPs):
   - Top customers like "Tamara Chand" contribute significantly to net profit with high-value orders.
   - Recommendation: Launch a VIP loyalty program to retain these high-margin customers and encourage repeat purchases.

4. REGIONAL EXPANSION:
   - The West region is the most profitable with the lowest discount rate (~11%).
   - Recommendation: Shift more marketing budget to the West region as it yields the highest ROI.
*/