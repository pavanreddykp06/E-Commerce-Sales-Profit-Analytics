CREATE DATABASE ecommerce_analytics;

USE ecommerce_analytics;

SHOW databases;

SELECT
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    COUNT(DISTINCT `Customer ID`) AS total_customers,
    SUM(Quantity) AS total_quantity,

    ROUND(
        SUM(Sales) / COUNT(DISTINCT `Order ID`),
        2
    ) AS average_order_value,

    ROUND(
        (SUM(Profit) / SUM(Sales)) * 100,
        2
    ) AS profit_margin_percentage

FROM orders;


SELECT
    `Order Year`,
    ROUND(SUM(Sales),2) AS Total_Sales,
    ROUND(SUM(Profit),2) AS Total_Profit,
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM orders
GROUP BY `Order Year`
ORDER BY `Order Year`;

WITH yearly_sales AS
(
SELECT
    `Order Year`,
    ROUND(SUM(Sales),2) AS Total_Sales,
    ROUND(SUM(Profit),2) AS Total_Profit,
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM orders
GROUP BY `Order Year`
)

SELECT *,
LAG(Total_Sales)
OVER(
ORDER BY `Order Year`
) AS Previous_Year_Sales

FROM yearly_sales;


WITH yearly_sales AS
(
SELECT
    `Order Year`,
    ROUND(SUM(Sales),2) AS Total_Sales,
    ROUND(SUM(Profit),2) AS Total_Profit,
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM orders
GROUP BY `Order Year`
)

SELECT
    `Order Year`,
    Total_Sales,
    Total_Profit,
    Total_Orders,

    LAG(Total_Sales)
    OVER(
        ORDER BY `Order Year`
    ) AS Previous_Year_Sales,

    ROUND(
        (
            (Total_Sales -
             LAG(Total_Sales)
             OVER(ORDER BY `Order Year`)
            )
            /
            LAG(Total_Sales)
            OVER(ORDER BY `Order Year`)
        )*100,
        2
    ) AS YoY_Growth_Percentage

FROM yearly_sales;


WITH product_sales AS
(
SELECT
    Category,
    `Product Name`,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM orders
GROUP BY Category, `Product Name`
),

ranked_products AS
(
SELECT
    *,
    ROW_NUMBER()
    OVER(
        PARTITION BY Category
        ORDER BY Total_Sales DESC
    ) AS Product_Rank
FROM product_sales
)

SELECT *
FROM ranked_products
WHERE Product_Rank <= 3;



SELECT
    `Customer ID`,
    `Customer Name`,
    Segment,
    ROUND(SUM(Sales),2) AS Total_Sales,
    ROUND(SUM(Profit),2) AS Total_Profit,
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM orders
GROUP BY
    `Customer ID`,
    `Customer Name`,
    Segment
ORDER BY Total_Sales DESC
LIMIT 10;


SELECT
    Region,
    ROUND(SUM(Sales),2) AS Total_Sales,
    ROUND(SUM(Profit),2) AS Total_Profit,
    COUNT(DISTINCT `Order ID`) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,

    ROUND(
        SUM(Profit)/SUM(Sales)*100,
        2
    ) AS Profit_Margin,

    ROUND(
        SUM(Sales)/COUNT(DISTINCT `Order ID`),
        2
    ) AS Average_Order_Value

FROM orders

GROUP BY Region

ORDER BY Total_Sales DESC;




SELECT
    Region,
    State,

    ROUND(SUM(Sales),2) AS Total_Sales,
    ROUND(SUM(Profit),2) AS Total_Profit,

    COUNT(DISTINCT `Order ID`) AS Total_Orders,

    ROUND(
        SUM(Profit)/SUM(Sales)*100,
        2
    ) AS Profit_Margin,

    ROUND(
        SUM(Sales)/COUNT(DISTINCT `Order ID`),
        2
    ) AS AOV

FROM orders

GROUP BY
    Region,
    State

ORDER BY
    Total_Sales DESC;



SELECT
    Region,
    State,

    ROUND(SUM(Sales),2) AS Total_Sales,

    ROUND(SUM(Profit),2) AS Total_Profit,

    ROUND(
        SUM(Profit)/SUM(Sales)*100,
        2
    ) AS Profit_Margin

FROM orders

GROUP BY
    Region,
    State

HAVING
    SUM(Profit) < 0

ORDER BY
    Total_Profit;



WITH state_sales AS
(
SELECT

Region,

State,

ROUND(SUM(Sales),2) AS Total_Sales

FROM orders

GROUP BY Region,State
)

SELECT

*,

RANK()

OVER(

PARTITION BY Region

ORDER BY Total_Sales DESC

) AS Sales_Rank

FROM state_sales

ORDER BY Region,Sales_Rank;



WITH state_sales AS
(
SELECT
    Region,
    State,
    ROUND(SUM(Sales),2) AS Total_Sales
FROM orders
GROUP BY Region, State
)

SELECT *,
RANK()
OVER(
PARTITION BY Region
ORDER BY Total_Sales DESC
) AS Sales_Rank
FROM state_sales
ORDER BY Region, Sales_Rank;








































