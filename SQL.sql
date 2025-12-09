CREATE DATABASE insurance;

USE insurance;

-- ====================================================================

-- Creating Customer Master Table

CREATE TABLE customer_master (
  customer_id varchar(20) PRIMARY KEY NOT NULL,
  full_name varchar(100) NOT NULL,
  age int DEFAULT NULL,
  gender varchar(10) DEFAULT NULL,
  marital_status varchar(15) DEFAULT NULL,
  occupation varchar(30) DEFAULT NULL,
  region varchar(50) DEFAULT NULL,
  smoking_status varchar(10) DEFAULT NULL,
  pre_existing_illness varchar(10) DEFAULT NULL,
  risk_score decimal(4,3) CHECK (risk_score BETWEEN 0 AND 1 ),
  date_joined date DEFAULT NULL
  );

-- =============================================

-- Creating Customer Feedback Table
CREATE TABLE customer_feedback (
  feedback_id varchar(20) PRIMARY KEY NOT NULL,
  customer_id varchar(20) NOT NULL,
  date_submitted date DEFAULT NULL,
  feedback_text varchar(500) DEFAULT NULL,
  satisfaction_score decimal(3,2) DEFAULT NULL,
  contacted_agent varchar(5) DEFAULT NULL,
  referred_claim varchar(5) DEFAULT NULL
  );

-- =============================================

-- Creating Policy Details Table
CREATE TABLE policy_details (
  policy_id 			varchar(20) PRIMARY KEY NOT NULL,
  customer_id 			varchar(20) NOT NULL,
  product_type 			varchar(50) DEFAULT NULL,
  coverage_amount 		int DEFAULT NULL,
  annual_premium 		int DEFAULT NULL,
  policy_start_date 	date DEFAULT NULL,
  policy_end_date 		date DEFAULT NULL,
  agent_id				varchar(50) NOT NULL,
  status 				varchar(20) DEFAULT NULL
  );
  
  -- =============================================

-- Creating Claim History Table
CREATE TABLE claim_history (
  claim_id 			varchar(20) PRIMARY KEY,
  policy_id 		varchar(20) NOT NULL,
  claim_date 		date DEFAULT NULL,
  claim_amount		decimal(12,2) DEFAULT NULL,
  claim_status 		varchar(25) DEFAULT NULL,
  claim_type 		varchar(50) DEFAULT NULL,
  fraud_flag 		varchar(20) DEFAULT NULL,
  days_to_process 	int DEFAULT NULL
  );
  
-- ====================================================================

-- Creating Agents Info Table
  CREATE TABLE agents_info (
  agent_id varchar(20) PRIMARY KEY NOT NULL,
  region varchar(25) NOT NULL,
  join_date date DEFAULT NULL,
  total_policies_sold int DEFAULT NULL,
  lapsed_policies int DEFAULT NULL,
  avg_premium_sold int DEFAULT NULL,
  fraud_association int DEFAULT NULL
  );

-- ================================================================================================================================

-- Now We will load the data from csv files into tables

-- Into customer master table
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/customer_master.csv'
INTO TABLE customer_master
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- ================================================================================================================================
-- Into customer feedback table
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/customerfeedback.csv'
INTO TABLE customer_feedback
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- ===================================================================================================================================
-- Into policy details table
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/policydetails.csv'
INTO TABLE policy_details
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


-- ===================================================================================================================================
-- Into agents info table
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/agentinfo.csv'
INTO TABLE agents_info
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;


-- ===================================================================================================================================
-- Into Claim History Table
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/claimhistory.csv'
INTO TABLE claim_history
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

--- ===================================== Adding all Foreign Keys ================================

ALTER TABLE policy_details 
ADD CONSTRAINT fk_policy_customer
FOREIGN KEY (customer_id) REFERENCES customer_master(customer_id);

ALTER TABLE policy_details 
ADD CONSTRAINT fk_policy_agent
FOREIGN KEY (agent_id) REFERENCES agents_info(agent_id);

ALTER TABLE claim_history
ADD CONSTRAINT fk_claim_policy
FOREIGN KEY (policy_id) REFERENCES policy_details(policy_id);

ALTER TABLE customer_feedback
ADD CONSTRAINT fk_feedback_customer
FOREIGN KEY (customer_id) REFERENCES customer_master(customer_id);

-- =====================================================================================================================


-- ==================================== See the Data ============================================

SELECT 
    (SELECT COUNT(*) FROM customer_master) AS total_customers,
    (SELECT COUNT(*) FROM policy_details) AS total_policies,
    (SELECT COUNT(*) FROM claim_history) AS total_claims,
    (SELECT COUNT(*) FROM customer_feedback) AS feedback_entries,
    (SELECT COUNT(*) FROM agents_info) AS total_agents;
    
--- =======================================================================================================

--- 1) Most common product type (Policy distribution)
SELECT product_type, COUNT(*) AS Policy_count
FROM policy_details
GROUP BY product_type
ORDER BY COUNT(product_type) DESC;

--- =======================================================================================================
--- 2) Most common claim type
SELECT claim_type, COUNT(*) AS claim_count
FROM claim_history
GROUP BY claim_type
ORDER BY claim_count DESC;

--- =======================================================================================================
--- 3) Claims by year (Trend)
SELECT YEAR(claim_date) AS Year, COUNT(*) AS claim_count
FROM claim_history
GROUP BY YEAR(claim_date)
ORDER BY Year;

--- =======================================================================================================
--- 4) Highest revenue Year (Premium trend) 
SELECT YEAR(policy_start_date) AS Year, SUM(annual_premium) AS Revenue
FROM policy_details
GROUP BY YEAR(policy_start_date)
ORDER BY Revenue DESC;

--- =======================================================================================================
--- 5) Agents performance ranking
SELECT agent_id, COUNT(*) AS policy_sold
FROM policy_details
GROUP BY agent_id
ORDER BY policy_sold DESC
LIMIT 10;

--- =======================================================================================================


--- ==============================================Advance - Queries =========================================================

--- 1) Rank Agents Based on Policy Sales

SELECT agent_id, COUNT(*) AS total_policies,
RANK() OVER ( ORDER BY COUNT(*) DESC ) AS Ranking
FROM policy_details
GROUP BY agent_id
ORDER BY Ranking;

--- =======================================================================================================
--- 2) Running Premium Revenue Over Time

SELECT YEAR(policy_start_date) AS Year, SUM(annual_premium) AS yearly_revenue,
SUM(SUM(annual_premium)) OVER (ORDER BY YEAR(policy_start_date)) AS cumulative_revenue
FROM policy_details
GROUP BY YEAR(policy_start_date)
ORDER BY Year;


--- =======================================================================================================
--- 3) Identify Top 10% High-Risk Customers (percentile) 

SELECT * FROM (
    SELECT 
        customer_id,
        full_name,
        risk_score,
        NTILE(10) OVER (ORDER BY risk_score DESC) AS risk_percentile
    FROM customer_master
) AS x
WHERE risk_percentile = 1;


--- =======================================================================================================
--- 4) Customer-Policy-Claim-Feedback 360 with Analytics

SELECT 
    c.customer_id,
    c.full_name,
    c.region,
    p.product_type,
    p.annual_premium,
    ch.claim_amount,
    AVG(f.satisfaction_score) OVER (PARTITION BY c.customer_id) AS avg_feedback,
    SUM(ch.claim_amount) OVER (PARTITION BY c.customer_id) AS total_claim_paid,
    RANK() OVER (ORDER BY SUM(ch.claim_amount) OVER (PARTITION BY c.customer_id) DESC) AS high_claim_rank
FROM customer_master c
LEFT JOIN policy_details p ON c.customer_id = p.customer_id
LEFT JOIN claim_history ch ON p.policy_id = ch.policy_id
LEFT JOIN customer_feedback f ON c.customer_id = f.customer_id;

--- ======================================================================================================================================================
--- ======================================================================================================================================================













