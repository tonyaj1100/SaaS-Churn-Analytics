-- =========================================================================
-- SaaS MRR & Churn Analytics - Database Architecture
-- =========================================================================
-- This script contains the PostgreSQL schema for the Periodic Snapshot 
-- database used in the SaaS Churn Analytics Power BI dashboard.
-- =========================================================================

-- -------------------------------------------------------------------------
-- PHASE 1: DIMENSION TABLES (The "Who" and "What")
-- -------------------------------------------------------------------------

-- 1. Software Tiers Dimension
-- Holds the pricing and naming for the three SaaS tiers (Basic, Pro, Enterprise)
CREATE TABLE dim_software_tiers (
    tier_id INT PRIMARY KEY,
    plan_name VARCHAR(50),
    monthly_price NUMERIC(10, 2)
);

-- 2. Clients Dimension
-- Holds all static/slowly changing information about the 4,500 clients
CREATE TABLE dim_clients (
    client_id INT PRIMARY KEY,
    company_name VARCHAR(255),
    industry VARCHAR(100),
    signup_date DATE,
    tier_id INT REFERENCES dim_software_tiers(tier_id)
);


-- -------------------------------------------------------------------------
-- PHASE 2: FACT TABLE (The Measurable Events)
-- -------------------------------------------------------------------------

-- 3. Monthly MRR Snapshots Fact Table
-- A periodic snapshot table recording the exact state of every client 
-- on the last day of every month over a 24-month period.
CREATE TABLE fact_monthly_mrr_snapshots (
    log_id VARCHAR(50) PRIMARY KEY,
    snapshot_date DATE,
    logins INT,
    active_mrr NUMERIC(10, 2),
    churn_flag INT,
    client_id INT REFERENCES dim_clients(client_id),
    tier_id INT REFERENCES dim_software_tiers(tier_id)
);


-- -------------------------------------------------------------------------
-- PHASE 3: ETL DATA INSERTION (From Staging to Production)
-- -------------------------------------------------------------------------

-- Note: Raw simulated data was cleaned in Python (Pandas) and loaded into 
-- a temporary 'staging_logs' table. 

-- The following query transforms the staging data into the production fact table
-- by joining it with the Client dimension to inherit the correct tier_id.

INSERT INTO fact_monthly_mrr_snapshots (
    log_id, 
    snapshot_date, 
    logins, 
    active_mrr, 
    churn_flag, 
    client_id, 
    tier_id
)
SELECT 
    s.log_id, 
    s.snapshot_date, 
    s.logins, 
    s.billed_amount, 
    s.churn_flag, 
    s.client_ref, 
    c.tier_id      
FROM staging_logs s
JOIN dim_clients c ON s.client_ref = c.client_id;

-- =========================================================================
-- End of Script
-- =========================================================================