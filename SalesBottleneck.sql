-- ============================================================================
-- Project: Unlocking Revenue: Identifying Bottlenecks in Regional Sales Pipeline
-- File:    SalesBottleneck.sql
-- Dialect: SQLite 3 (loaded from RegionalSales2025.csv into table regional_sales)
-- ============================================================================

-- 1. Monthly trend of sales across all regions
SELECT
    strftime('%Y-%m', Date) AS SalesMonth,
    Region,
    COUNT(*) AS TotalOrders,
    SUM(CASE WHEN OrderStatus = 'Completed' THEN 1 ELSE 0 END) AS CompletedOrders,
    ROUND(SUM(CASE WHEN OrderStatus = 'Completed' THEN TotalAmount ELSE 0 END), 2) AS CompletedSales,
    ROUND(SUM(CASE WHEN OrderStatus IN ('Cancelled', 'Returned') THEN TotalAmount ELSE 0 END), 2) AS LostRevenue,
    ROUND(SUM(TotalAmount), 2) AS GrossSales
FROM regional_sales
GROUP BY strftime('%Y-%m', Date), Region
ORDER BY SalesMonth ASC, Region ASC;
-- +------------+--------+-------------+-----------------+----------------+-------------+------------+
-- | SalesMonth | Region | TotalOrders | CompletedOrders | CompletedSales | LostRevenue | GrossSales |
-- +------------+--------+-------------+-----------------+----------------+-------------+------------+
-- | 2025-01    | East   |         917 |             809 |      303964.05 |    41938.00 |  345902.05 |
-- | 2025-01    | North  |         794 |             626 |      240830.95 |    66124.15 |  306955.10 |
-- | 2025-01    | South  |         657 |             380 |      126809.05 |   103093.35 |  229902.40 |
-- | 2025-01    | West   |        1031 |             940 |      351148.70 |    41157.75 |  392306.45 |
-- | ...        | ...    |   (48 rows) |                 |                |             |            |
-- +------------+--------+-------------+-----------------+----------------+-------------+------------+

-- 2. Percentage of cancelled and returned orders per region
SELECT
    Region,
    COUNT(*) AS TotalOrders,
    SUM(CASE WHEN OrderStatus = 'Completed' THEN 1 ELSE 0 END) AS CompletedOrders,
    SUM(CASE WHEN OrderStatus = 'Cancelled' THEN 1 ELSE 0 END) AS CancelledOrders,
    SUM(CASE WHEN OrderStatus = 'Returned' THEN 1 ELSE 0 END) AS ReturnedOrders,
    ROUND(100.0 * SUM(CASE WHEN OrderStatus = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(*), 2) AS CancelledPct,
    ROUND(100.0 * SUM(CASE WHEN OrderStatus = 'Returned' THEN 1 ELSE 0 END) / COUNT(*), 2) AS ReturnedPct,
    ROUND(100.0 * SUM(CASE WHEN OrderStatus IN ('Cancelled', 'Returned') THEN 1 ELSE 0 END) / COUNT(*), 2) AS CombinedLossOrderPct
FROM regional_sales
GROUP BY Region
ORDER BY CombinedLossOrderPct DESC;
-- +--------+-------------+-----------------+-----------------+----------------+--------------+-------------+----------------------+
-- | Region | TotalOrders | CompletedOrders | CancelledOrders | ReturnedOrders | CancelledPct | ReturnedPct | CombinedLossOrderPct |
-- +--------+-------------+-----------------+-----------------+----------------+--------------+-------------+----------------------+
-- | South  |        9507 |            5105 |            2078 |           2324 |        21.86 |       24.45 |                46.30 |
-- | North  |       12114 |            9382 |            1455 |           1277 |        12.01 |       10.54 |                22.55 |
-- | East   |       13348 |           11737 |             677 |            934 |         5.07 |        7.00 |                12.07 |
-- | West   |       15031 |           13564 |             590 |            877 |         3.93 |        5.83 |                 9.76 |
-- +--------+-------------+-----------------+-----------------+----------------+--------------+-------------+----------------------+

-- 3. Identify top 3 regions/products with most revenue loss (cancelled/returned)
SELECT
    Region,
    ProductName,
    Category,
    SUM(CASE WHEN OrderStatus = 'Cancelled' THEN 1 ELSE 0 END) AS CancelledOrders,
    SUM(CASE WHEN OrderStatus = 'Returned' THEN 1 ELSE 0 END) AS ReturnedOrders,
    COUNT(*) AS TotalLostOrders,
    ROUND(SUM(CASE WHEN OrderStatus = 'Cancelled' THEN TotalAmount ELSE 0 END), 2) AS CancelledLoss,
    ROUND(SUM(CASE WHEN OrderStatus = 'Returned' THEN TotalAmount ELSE 0 END), 2) AS ReturnedLoss,
    ROUND(SUM(TotalAmount), 2) AS TotalRevenueLoss
FROM regional_sales
WHERE OrderStatus IN ('Cancelled', 'Returned')
GROUP BY Region, ProductName, Category
ORDER BY TotalRevenueLoss DESC
LIMIT 3;
-- +--------+----------------------+-----------------+-----------------+----------------+-----------------+---------------+--------------+------------------+
-- | Region | ProductName          | Category        | CancelledOrders | ReturnedOrders | TotalLostOrders | CancelledLoss | ReturnedLoss | TotalRevenueLoss |
-- +--------+----------------------+-----------------+-----------------+----------------+-----------------+---------------+--------------+------------------+
-- | South  | Smart LED TV 43"     | Electronics     |             171 |            222 |             393 |     100716.00 |    120477.00 |        221193.00 |
-- | South  | Ergonomic Mesh Chair | Furniture       |             111 |            113 |             224 |      82451.70 |     81180.10 |        163631.80 |
-- | South  | Air Fryer XL         | Home Appliances |             137 |            254 |             391 |      52660.80 |    106855.95 |        159516.75 |
-- +--------+----------------------+-----------------+-----------------+----------------+-----------------+---------------+--------------+------------------+

-- 4. Average order value (AOV) by product category
SELECT
    Category,
    COUNT(*) AS TotalOrders,
    SUM(CASE WHEN OrderStatus = 'Completed' THEN 1 ELSE 0 END) AS CompletedOrders,
    ROUND(AVG(TotalAmount), 2) AS GrossAverageOrderValue,
    ROUND(AVG(CASE WHEN OrderStatus = 'Completed' THEN TotalAmount END), 2) AS CompletedAverageOrderValue,
    ROUND(SUM(CASE WHEN OrderStatus = 'Completed' THEN TotalAmount ELSE 0 END), 2) AS CompletedRevenue
FROM regional_sales
GROUP BY Category
ORDER BY CompletedAverageOrderValue DESC;
-- +-----------------+-------------+-----------------+------------------------+----------------------------+------------------+
-- | Category        | TotalOrders | CompletedOrders | GrossAverageOrderValue | CompletedAverageOrderValue | CompletedRevenue |
-- +-----------------+-------------+-----------------+------------------------+----------------------------+------------------+
-- | Electronics     |       12214 |            9396 |                 504.60 |                     502.47 |       4721214.10 |
-- | Furniture       |        6547 |            5269 |                 492.83 |                     490.72 |       2585602.70 |
-- | Home Appliances |       10843 |            8418 |                 393.32 |                     390.64 |       3288418.95 |
-- | Apparel         |       10795 |            8744 |                 252.64 |                     252.94 |       2211706.90 |
-- | Office Supplies |        9601 |            7961 |                 230.88 |                     231.42 |       1842332.10 |
-- +-----------------+-------------+-----------------+------------------------+----------------------------+------------------+

-- 5. Top 5 performing sales agents (by completed revenue)
SELECT
    SalesAgent,
    Region,
    COUNT(*) AS TotalAssignedOrders,
    SUM(CASE WHEN OrderStatus = 'Completed' THEN 1 ELSE 0 END) AS CompletedOrders,
    ROUND(100.0 * SUM(CASE WHEN OrderStatus = 'Completed' THEN 1 ELSE 0 END) / COUNT(*), 2) AS CompletionRatePct,
    ROUND(SUM(CASE WHEN OrderStatus = 'Completed' THEN TotalAmount ELSE 0 END), 2) AS CompletedRevenue,
    ROUND(AVG(CASE WHEN OrderStatus = 'Completed' THEN TotalAmount END), 2) AS AvgCompletedOrderValue
FROM regional_sales
GROUP BY SalesAgent, Region
ORDER BY CompletedRevenue DESC
LIMIT 5;
-- +--------------+--------+---------------------+-----------------+-------------------+------------------+------------------------+
-- | SalesAgent   | Region | TotalAssignedOrders | CompletedOrders | CompletionRatePct | CompletedRevenue | AvgCompletedOrderValue |
-- +--------------+--------+---------------------+-----------------+-------------------+------------------+------------------------+
-- | Vikram Joshi | West   |                5937 |            5399 |             90.94 |       1959576.00 |                 362.95 |
-- | Sneha Patel  | West   |                5734 |            5223 |             91.09 |       1940076.20 |                 371.45 |
-- | Aarav Mehta  | East   |                5418 |            4861 |             89.72 |       1801088.95 |                 370.52 |
-- | Priya Nair   | East   |                4762 |            4132 |             86.77 |       1511492.85 |                 365.80 |
-- | Ananya Verma | North  |                4684 |            3695 |             78.89 |       1351301.35 |                 365.71 |
-- +--------------+--------+---------------------+-----------------+-------------------+------------------+------------------------+

-- 6. Category-wise total sales and contribution to grand total
SELECT
    Category,
    COUNT(*) AS TotalOrders,
    SUM(CASE WHEN OrderStatus = 'Completed' THEN 1 ELSE 0 END) AS CompletedOrders,
    ROUND(SUM(CASE WHEN OrderStatus = 'Completed' THEN TotalAmount ELSE 0 END), 2) AS CompletedSales,
    ROUND(
        100.0 * SUM(CASE WHEN OrderStatus = 'Completed' THEN TotalAmount ELSE 0 END)
        / SUM(SUM(CASE WHEN OrderStatus = 'Completed' THEN TotalAmount ELSE 0 END)) OVER (),
        2
    ) AS CompletedSalesContributionPct,
    ROUND(SUM(TotalAmount), 2) AS GrossSales,
    ROUND(
        100.0 * SUM(TotalAmount) / SUM(SUM(TotalAmount)) OVER (),
        2
    ) AS GrossSalesContributionPct
FROM regional_sales
GROUP BY Category
ORDER BY CompletedSales DESC;
-- +-----------------+-------------+-----------------+----------------+---------------------------------+------------+---------------------------+
-- | Category        | TotalOrders | CompletedOrders | CompletedSales | CompletedSalesContributionPct   | GrossSales | GrossSalesContributionPct |
-- +-----------------+-------------+-----------------+----------------+---------------------------------+------------+---------------------------+
-- | Electronics     |       12214 |            9396 |     4721214.10 |                           32.23 | 6163127.85 |                     33.14 |
-- | Home Appliances |       10843 |            8418 |     3288418.95 |                           22.45 | 4264794.15 |                     22.93 |
-- | Furniture       |        6547 |            5269 |     2585602.70 |                           17.65 | 3226577.00 |                     17.35 |
-- | Apparel         |       10795 |            8744 |     2211706.90 |                           15.10 | 2727242.60 |                     14.66 |
-- | Office Supplies |        9601 |            7961 |     1842332.10 |                           12.58 | 2216644.60 |                     11.92 |
-- +-----------------+-------------+-----------------+----------------+---------------------------------+------------+---------------------------+

-- 7. List customers with highest frequency of returns (>= 3 times)
SELECT
    CustomerID,
    Region,
    COUNT(*) AS ReturnCount,
    SUM(Quantity) AS ReturnedUnits,
    ROUND(SUM(TotalAmount), 2) AS TotalReturnedValue,
    ROUND(AVG(TotalAmount), 2) AS AvgReturnedOrderValue
FROM regional_sales
WHERE OrderStatus = 'Returned'
GROUP BY CustomerID, Region
HAVING COUNT(*) >= 3
ORDER BY ReturnCount DESC, TotalReturnedValue DESC;
-- +------------+--------+-------------+---------------+--------------------+-----------------------+
-- | CustomerID | Region | ReturnCount | ReturnedUnits | TotalReturnedValue | AvgReturnedOrderValue |
-- +------------+--------+-------------+---------------+--------------------+-----------------------+
-- | CUST-2272  | South  |          28 |            81 |           12018.30 |                429.22 |
-- | CUST-1987  | South  |          25 |            66 |            9892.55 |                395.70 |
-- | CUST-2136  | South  |          25 |            70 |            9740.85 |                389.63 |
-- | CUST-2145  | South  |          25 |            75 |            9581.90 |                383.28 |
-- | CUST-2392  | South  |          23 |            73 |            9526.95 |                414.22 |
-- | ...        | ...    |  (705 rows) |               |                    |                       |
-- +------------+--------+-------------+---------------+--------------------+-----------------------+
