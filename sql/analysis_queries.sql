-- คำถาม: ยอดรวมการทำธุรกรรม (เดบิต/เครดิต) และยอดคงเหลือเฉลี่ยรายเดือนเป็นอย่างไร?
SELECT
    d.year,
    d.month_name,
    SUM(CASE WHEN t.is_credit = 1 THEN t.amount ELSE 0 END) AS total_credit,
    SUM(CASE WHEN t.is_debit = 1 THEN t.amount ELSE 0 END) AS total_debit,
    AVG(t.balance) AS average_monthly_balance
FROM
    fact_transactions t
JOIN
    dim_date d ON t.date_key = d.date_key
GROUP BY
    d.year,
    d.month_name,
    d.month 
ORDER BY
    d.year,
    d.month;

-- คำถาม: ธุรกรรมประเภทไหน (operation) ที่ได้รับความนิยมสูงสุด?
SELECT
    t.operation_category,
    COUNT(t.trans_id) AS number_of_transactions,
    SUM(t.abs_amount) AS total_transaction_amount
FROM
    fact_transactions t
GROUP BY
    t.operation_category
ORDER BY
    number_of_transactions DESC;

-- คำถาม: อัตราการผิดนัดชำระ (Default Rate) โดยรวมและแยกตามปีเป็นเท่าไร?
SELECT
    d.year,
    COUNT(l.loan_id) AS total_loans,
    SUM(CASE WHEN ls.is_default = 1 THEN 1 ELSE 0 END) AS defaulted_loans,
    CAST(SUM(CASE WHEN ls.is_default = 1 THEN 1 ELSE 0 END) AS DECIMAL(5,2)) * 100.0 / COUNT(l.loan_id) AS default_rate_percent
FROM
    fact_loans l
JOIN
    dim_loan_status ls ON l.status = ls.status_code
JOIN
    dim_date d ON l.date_key = d.date_key
GROUP BY
    d.year
ORDER BY
    d.year;

-- คำถาม: สินเชื่อตามกลุ่มความเสี่ยง (risk_category) มีอัตราดอกเบี้ยและระยะเวลาเฉลี่ยเป็นอย่างไร?
SELECT
    l.risk_category,
    COUNT(l.loan_id) AS number_of_loans,
    AVG(l.duration) AS average_duration_months
FROM
    fact_loans l
GROUP BY
    l.risk_category

-- คำถาม: เขตใด (District) มีอัตราเงินเดือนเฉลี่ยสูงและมีบัญชีสูงสุด?
SELECT
    dd.region,
    dd.economic_category,
    COUNT(da.account_id) AS total_accounts,
    AVG(dd.avg_salary) AS average_district_salary
FROM
    dim_account da
JOIN
    dim_district dd ON da.district_id_account = dd.district_id
GROUP BY
    dd.region,
    dd.economic_category
ORDER BY
    total_accounts DESC;
-- คำถาม: กลุ่มลูกค้าช่วงอายุใด (age_group) มีการทำธุรกรรมบ่อยที่สุดและมีจำนวนสินเชื่อมากที่สุด?
SELECT
    dc.age_group,
    COUNT(DISTINCT t.account_id) AS number_of_accounts,
    COUNT(t.trans_id) AS total_transactions,
    AVG(t.amount) AS avg_transaction_amount
FROM
    dim_client dc
JOIN
    dim_account da ON dc.client_id = da.client_id
LEFT JOIN
    fact_transactions t ON da.account_id = t.account_id
GROUP BY
    dc.age_group
ORDER BY
    total_transactions DESC;

-- คำถาม: ลูกค้าชอบเปิดบัญชี (account_open_date) ในวันไหนของสัปดาห์มากที่สุด?
SELECT
    d.day_name,
    COUNT(da.account_id) AS accounts_opened
FROM
    dim_account da
JOIN
    dim_date d ON da.account_open_date = d.date
GROUP BY
    d.day_name,
    d.day_of_week
ORDER BY
    accounts_opened DESC;

-- คำถาม: อัตราการเปลี่ยนแปลงของยอดธุรกรรมรวม (Year-over-Year Growth)
WITH YearlyTotals AS (
    SELECT
        d.year,
        SUM(t.amount) AS total_amount
    FROM
        fact_transactions t
    JOIN
        dim_date d ON t.date_key = d.date_key
    GROUP BY
        d.year
)
SELECT
    yt.year,
    yt.total_amount,
    LAG(yt.total_amount, 1) OVER (ORDER BY yt.year) AS previous_year_amount,
    (yt.total_amount - LAG(yt.total_amount, 1) OVER (ORDER BY yt.year)) / LAG(yt.total_amount, 1) OVER (ORDER BY yt.year) * 100 AS yoy_growth_percent
FROM
    YearlyTotals yt
ORDER BY
    yt.year;