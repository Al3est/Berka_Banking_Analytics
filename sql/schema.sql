CREATE TABLE dim_date (
    date_key INT PRIMARY KEY,
    date DATE NOT NULL,
    year INT,
    quarter INT,
    month INT,
    month_name VARCHAR(20),
    day INT,
    day_of_week INT,
    day_name VARCHAR(20),
    week_of_year INT,
    is_weekend BIT,
    is_month_start BIT,
    is_month_end BIT,
    is_quarter_start BIT,
    is_quarter_end BIT,
    is_year_start BIT,
    is_year_end BIT
);

CREATE INDEX idx_date_date ON dim_date(date);
CREATE INDEX idx_date_year_month ON dim_date(year, month);

-- Account Dimension
CREATE TABLE dim_account (
    account_id INT PRIMARY KEY,
    district_id_account INT,
    frequency VARCHAR(50),
    account_open_date DATE,
    client_id INT,
    client_birth_date DATE,
    district_id_client INT
);

CREATE INDEX idx_account_district ON dim_account(district_id_account);
CREATE INDEX idx_client_district ON dim_account(district_id_client);
CREATE INDEX idx_account_client ON dim_account(client_id);

-- Client Dimension
CREATE TABLE dim_client (
    client_id INT PRIMARY KEY,
    birth_date DATE,
    gender CHAR(1),
    age DECIMAL(5,2),
    age_group VARCHAR(20),
    district_id INT,
);

CREATE INDEX idx_client_district ON dim_client(district_id);
CREATE INDEX idx_client_age_group ON dim_client(age_group);

-- District Dimension
CREATE TABLE dim_district (
    district_id INT PRIMARY KEY,
    district_name VARCHAR(100),
    region VARCHAR(50),
    inhabitants INT,
    municipalities_lt_499 INT,
    municipalities_500_1999 INT,
    municipalities_2000_9999 INT,
    municipalities_gt_10000 INT,
    cities INT,
    urban_ratio DECIMAL(5,2),
    avg_salary DECIMAL(10,2),
    unemployment_95 DECIMAL(5,2),
    unemployment_96 DECIMAL(5,2),
    entrepreneurs_per_1000 DECIMAL(6,2),
    crimes_95 INT,
    crimes_96 INT,
    unemployment_change_95_96 DECIMAL(5,2),
    crime_change_95_96 INT,
    economic_category VARCHAR(50)
);

CREATE INDEX idx_district_region ON dim_district(region);
CREATE INDEX idx_district_economic ON dim_district(economic_category);

-- Loan Status Dimension (Lookup)
CREATE TABLE dim_loan_status (
    status_code CHAR(1) PRIMARY KEY,
    status_description VARCHAR(100),
    is_active BIT,
    is_default BIT
);

-- Fact Transactions
CREATE TABLE fact_transactions (
    trans_id INT PRIMARY KEY,
    account_id INT NOT NULL,
    date_key INT NOT NULL,
    date DATE NOT NULL,
    type VARCHAR(50),
    operation VARCHAR(50),
    operation_category VARCHAR(50),
    amount DECIMAL(15,2),
    balance DECIMAL(15,2),
    k_symbol VARCHAR(50),
    bank VARCHAR(10),
    account VARCHAR(20),
    abs_amount DECIMAL(15,2),
    is_debit BIT,
    is_credit BIT,
    FOREIGN KEY (account_id) REFERENCES dim_account(account_id),
    FOREIGN KEY (date_key) REFERENCES dim_date(date_key)
);

CREATE INDEX idx_trans_account ON fact_transactions(account_id);
CREATE INDEX idx_trans_date ON fact_transactions(date_key);
CREATE INDEX idx_trans_date_account ON fact_transactions(date_key, account_id);
CREATE INDEX idx_trans_operation ON fact_transactions(operation_category);

-- Fact Loans
CREATE TABLE fact_loans (
    loan_id INT PRIMARY KEY,
    account_id INT NOT NULL,
    district_id INT,
    date_key INT NOT NULL,
    date DATE NOT NULL,
    amount DECIMAL(15,2),
    duration INT,
    payments DECIMAL(10,2),
    status CHAR(1),
    total_repayment DECIMAL(15,2),
    interest_amount DECIMAL(15,2),
    interest_rate DECIMAL(5,2),
    risk_category VARCHAR(50),
    FOREIGN KEY (account_id) REFERENCES dim_account(account_id),
    FOREIGN KEY (district_id) REFERENCES dim_district(district_id),
    FOREIGN KEY (date_key) REFERENCES dim_date(date_key),
    FOREIGN KEY (status) REFERENCES dim_loan_status(status_code)
);

CREATE INDEX idx_loans_account ON fact_loans(account_id);
CREATE INDEX idx_loans_district ON fact_loans(district_id);
CREATE INDEX idx_loans_status ON fact_loans(status);
CREATE INDEX idx_loans_risk ON fact_loans(risk_category);