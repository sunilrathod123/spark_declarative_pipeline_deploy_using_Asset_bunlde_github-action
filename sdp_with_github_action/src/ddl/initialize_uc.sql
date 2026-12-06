
-- =========================================================
-- UNITY CATALOG INITIALIZATION
-- Environment: DEV / QA / PROD
-- =========================================================

-- 1. CREATE CATALOG

CREATE CATALOG IF NOT EXISTS IDENTIFIER(:catalog)
COMMENT 'Created through Databricks Asset Bundle';

-- 2. CREATE SCHEMAS

CREATE SCHEMA IF NOT EXISTS IDENTIFIER(:bronze_schema);

CREATE SCHEMA IF NOT EXISTS IDENTIFIER(:silver_schema);

CREATE SCHEMA IF NOT EXISTS IDENTIFIER(:gold_schema);


-- =========================================================
-- 3. BRONZE TABLES
-- =========================================================

CREATE TABLE IF NOT EXISTS IDENTIFIER(:employee_bronze)
(
    employee_id BIGINT,
    employee_name STRING,
    department STRING,
    salary DECIMAL(18,2),
    created_at TIMESTAMP
)
USING DELTA;


-- =========================================================
-- 4. SILVER TABLES
-- =========================================================

CREATE TABLE IF NOT EXISTS IDENTIFIER(:employee_silver)
(
    employee_id BIGINT,
    employee_name STRING,
    department STRING,
    salary DECIMAL(18,2),
    created_at TIMESTAMP,
    updated_at TIMESTAMP
)
USING DELTA;


-- =========================================================
-- 5. GOLD TABLES
-- =========================================================

CREATE TABLE IF NOT EXISTS IDENTIFIER(:employee_gold)
(
    employee_id BIGINT,
    employee_name STRING,
    department STRING,
    salary DECIMAL(18,2),
    created_at TIMESTAMP
)
USING DELTA;


CREATE TABLE IF NOT EXISTS IDENTIFIER(:department_gold)
(
    department_id BIGINT,
    department_name STRING,
    created_at TIMESTAMP
)
USING DELTA;


-- =========================================================
-- 6. VALIDATION
-- =========================================================

SHOW SCHEMAS IN IDENTIFIER(:catalog);

SHOW TABLES IN IDENTIFIER(:gold_schema);
