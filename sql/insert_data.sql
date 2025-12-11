BULK INSERT fact_transactions
FROM 'C:/Users/13est/Documents/Al3est/DA/bank-analytics/data/processed/fact_transactions.csv'
WITH 
(   
    FORMAT = 'CSV',
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0d0a',
    FIRSTROW = 2
);

BULK INSERT fact_loans
FROM 'C:/Users/13est/Documents/Al3est/DA/bank-analytics/data/processed/fact_loans.csv'
WITH 
(   
    FORMAT = 'CSV',
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0d0a',
    FIRSTROW = 2
);

BULK INSERT dim_loan_status
FROM 'C:/Users/13est/Documents/Al3est/DA/bank-analytics/data/processed/dim_loan_status.csv'
WITH 
(   
    FORMAT = 'CSV',
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0d0a',
    FIRSTROW = 2
);

BULK INSERT dim_district
FROM 'C:/Users/13est/Documents/Al3est/DA/bank-analytics/data/processed/dim_district.csv'
WITH 
(   
    FORMAT = 'CSV',
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0d0a',
    FIRSTROW = 2
);

BULK INSERT dim_date
FROM 'C:/Users/13est/Documents/Al3est/DA/bank-analytics/data/processed/dim_date.csv'
WITH 
(   
    FORMAT = 'CSV',
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0d0a',
    FIRSTROW = 2
);

BULK INSERT dim_client
FROM 'C:/Users/13est/Documents/Al3est/DA/bank-analytics/data/processed/dim_client.csv'
WITH 
(   
    DATAFILETYPE = 'char',
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0d0a',
    FIRSTROW = 2
);

BULK INSERT dim_account
FROM 'C:/Users/13est/Documents/Al3est/DA/bank-analytics/data/processed/dim_account.csv'
WITH 
(   
    FORMAT = 'CSV',
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0d0a',
    FIRSTROW = 2
);