-- ====================================================================
-- PROJECT: GCC RETAIL SUPPLY CHAIN ANALYSIS
-- DATA ENGINEERING LAYER: DATABASE SCHEMAS & PRODUCTION VIEWS
-- TARGET MARKET: UAE (DUBAI, ABU DHABI, SHARJAH)
-- AUTHOR: CERTIFIED DATA ANALYST (IT VEDANT)
-- ====================================================================

-- 1. Initializing Corporate Transactional Ledger Table
CREATE TABLE IF NOT EXISTS uae_retail_ledger (
    transaction_id VARCHAR(50) PRIMARY KEY,
    order_date DATE NOT NULL,
    fulfillment_node VARCHAR(50) NOT NULL,
    product_category VARCHAR(100) NOT NULL,
    revenue_aed DECIMAL(15, 2) NOT NULL,
    freight_cost_aed DECIMAL(15, 2) NOT NULL,
    inventory_holding_cost_aed DECIMAL(15, 2) NOT NULL
);

-- 2. Deploying Analytical Business Intelligence View Layer
-- Utilizing CTEs and Window Functions (LAG) to compute core financial variances
CREATE OR REPLACE VIEW v_gcc_supply_chain_bi AS
WITH monthly_metrics AS (
    SELECT 
        transaction_id,
        order_date,
        fulfillment_node AS uae_emirate,
        product_category,
        revenue_aed,
        freight_cost_aed,
        inventory_holding_cost_aed,
        LAG(revenue_aed, 1) OVER (
            PARTITION BY fulfillment_node, product_category 
            ORDER BY order_date
        ) AS prev_month_revenue
    FROM uae_retail_ledger
)
SELECT 
    transaction_id,
    order_date,
    uae_emirate,
    product_category,
    revenue_aed,
    freight_cost_aed,
    inventory_holding_cost_aed,
    (revenue_aed - (freight_cost_aed + inventory_holding_cost_aed)) AS net_profit_aed,
    COALESCE(revenue_aed - prev_month_revenue, 0) AS revenue_variance_aed
FROM monthly_metrics;