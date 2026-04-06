-- Top performing SKUs by total sales
SELECT 
    Item_Identifier,
    Item_Type,
    SUM(Item_Outlet_Sales) AS total_sales,
    COUNT(*) AS units_sold,
    AVG(Item_Outlet_Sales) AS avg_sale_value
FROM blinkit_sales
GROUP BY Item_Identifier, Item_Type
ORDER BY total_sales DESC
LIMIT 20;

-- Regional sales trends by outlet type and location
SELECT 
    Outlet_Location_Type,
    Outlet_Type,
    SUM(Item_Outlet_Sales) AS total_sales,
    COUNT(DISTINCT Outlet_Identifier) AS outlet_count,
    AVG(Item_Outlet_Sales) AS avg_sales_per_item
FROM blinkit_sales
GROUP BY Outlet_Location_Type, Outlet_Type
ORDER BY total_sales DESC;

-- High-return product cluster (low rating + high visibility = return risk)
SELECT 
    Item_Type,
    COUNT(*) AS item_count,
    AVG(Item_Visibility) AS avg_visibility,
    AVG(Item_MRP) AS avg_mrp,
    SUM(Item_Outlet_Sales) AS total_sales
FROM blinkit_sales
WHERE Item_Rating < 4.0
GROUP BY Item_Type
ORDER BY item_count DESC;

-- Category-level sales breakdown
SELECT 
    Item_Type,
    SUM(Item_Outlet_Sales) AS total_sales,
    ROUND(SUM(Item_Outlet_Sales) * 100.0 / 
        (SELECT SUM(Item_Outlet_Sales) FROM blinkit_sales), 2) AS pct_of_total
FROM blinkit_sales
GROUP BY Item_Type
ORDER BY total_sales DESC;
