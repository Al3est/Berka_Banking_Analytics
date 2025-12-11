# Berka Banking Analytics - Data Analysis Project

Banking analytics project demonstrating data analysis skills using the Czech Banking Dataset (Berka)

---

## Project Overview
### Business Problem
Financial institutions need to understand customer behavior, assess loan risk, and optimize operations. This project addresses the critical need to **identify and mitigate loan default risk** by answering:
- **Which customer segments (Age, Region) pose the highest risk?**
- **How does the loan's duration influence the default probability?**
- **What is the overall portfolio health and default rate trend over time?**
  
Built a complete analytics solution using:
1. **Python** - Data cleaning, transformation
2. **SQL** - Data modeling, Analytical queries
3. **Power BI** - Interactive dashboards and visualizations

## Key Features

### Data Engineering
- ETL pipeline transforming raw, transactional data into a **Star Schema** optimized for BI and risk analysis.
- Creation of core dimensions: `dim_date`, `dim_client`, `dim_district`, and the central fact table: `fact_loans`.

### Advanced Analytics (Methodology & Rationale)
- **Dimensional Modeling:** Utilized a Star Schema for speed and simplicity in query aggregation, crucial for real-time dashboard performance in Power BI.
- **Risk Calculation Logic:** Defined loan status using `dim_loan_status` to accurately categorize and calculate the Default Rate (DR) as the primary risk KPI.
- **Geospatial & Socio-Economic Correlation:** Performed join analysis between loan performance (`fact_loans`) and district characteristics (`dim_district`) to identify external risk drivers (e.g., average salary, unemployment) and map geographical risk.

### Business Intelligence (Power BI Dashboard)
- **Loan Portfolio Risk Dashboard:** An interactive report designed for Risk Managers and Portfolio Analysts, featuring **One KPI Card** and **Six Core Charts**:
    * **KPI Card:** Displaying the current overall Default Rate.
    * **1. Risk Composition:** **Donut Chart** showing the percentage breakdown of **Total Loans By Risk Categories** (Low, Medium, High Risk).
    * **2. Time-Series Tracking:** Line Chart showing **Total Loan Volume By Month**.
    * **3. Risk Correlation:** Scatter Plot illustrating **Default Rate by Average Salaries**.
    * **4. Product Risk:** Line Chart illustrating **Default Rate vs. Loan Duration**.
    * **5. Geographical Risk:** **Map Visualization** showing **Default Rate across Districts**. 
    * **6. Demographic Risk:** **Cluster Bar Chart** showing **Default Rate by Client Age Group**.

---

## 💡 Key Insights, Actions, and Rationale

| Visualization / Analysis | Key Insight | Recommended Action | Rationale for Design/Action |
| :--- | :--- | :--- | :--- |
| **Donut Chart: Loan Volume by Risk Category** | **6.6%** of the total portfolio falls within the **High Risk** category. | **Action:** Immediately review lending policies for the High Risk segment and increase interest rates to appropriately compensate for the risk. | **Rationale:** The Donut Chart clearly communicates the **proportion** of risk concentration to executives, emphasizing the need for active Concentration Risk management. |
| **Map: DR across Districts** | **Western and Eastern districts** of the Czech Republic consistently show a **significantly higher** Default Rate compared to the central districts. | **Action:** Allocate additional resources for local collection efforts in high-risk districts and consider pausing aggressive marketing campaigns there. | **Rationale:** The Map provides a clear **geographical risk signal**, making it easy for management to allocate regional resources effectively. |
| **Cluster Bar Chart: DR by Age Group** | The **Age group of 18-25** has the highest DR, while the **age group of 26-35** has the lowest. | **Action:** Rerun the credit scoring model for the high-risk age group, potentially weighting factors like employment stability more heavily for them. | **Rationale:** The Bar Chart is the ideal visualization for comparing a metric (DR) across distinct **categorical segments** (Age Groups). |
| **Scatter Plot: DR vs. Average Salary** | Districts with an **Average Salary below 9,100** exhibit a higher Default Rate. | **Action:** Implement stricter **Lending Limits** or use a more conservative Credit Scoring model for clients residing in these lower-income districts. | **Rationale:** Linking DR to socio-economic data proves that risk is influenced by the surrounding economic environment, which is best shown via a correlation plot. |
| **Line Chart: DR vs. Loan Duration** | Loans with a term **exceeding 24 months** show a clear, steep spike in the Default Rate. | **Action:** **Cap the maximum loan duration** at 48 months, or introduce a significant interest rate premium for any term beyond this threshold. | **Rationale:** The Line Chart effectively visualizes the product design risk and supports data-driven policy changes. |
| **Line Chart: Total Loan Volume By Month** | Identified growth during **April to June, November to December** and a volume peak in **June And December**. | **Action:** Investigate and replicate the successful marketing campaigns from the peak month, while analyzing the cause of the slow-down. | **Rationale:** Time-Series analysis allows Portfolio Managers to track growth efficacy and plan future budget and marketing strategies. |

---

## Project Structure

```
berka-banking-analytics/
│
├── data/
│   ├── raw/                       # Original Berka dataset
│   │   ├── account.csv
│   │   ├── client.csv
│   │   ├── disp.csv
│   │   ├── card.csv
│   │   ├── loan.csv
│   │   ├── order.csv
│   │   ├── trans.csv              # Can't upload to github file too large
│   │   └── district.csv
│   │
│   └── processed/                 # Transformed data
│       ├── dim_date.csv
│       ├── dim_account.csv
│       ├── dim_client.csv
│       ├── dim_district.csv
│       ├── dim_loan_status.csv
│       ├── fact_transactions.csv  # Can't upload to github file too large
│       ├── fact_loans.csv
│
├── notebooks/
│   ├── data_exploration.ipynb
│   └── star_schema.ipynb          # Python notebook that use for create star schema
│
├── sql/
│   ├── schema.sql                 # Database schema creation
│   ├── analysis_queries.sql   
│   └── insert_data.sql            # Insert data from CSV files to SQL Server
│
├── Power BI/
│   ├── banking_dashboard.pbix     # Power BI report
│
├── images/
│   └── dashboard_screenshots/     # Dashboard images for documentation
│
├── README.md                      # This file
│
└── .gitignore                     # Ignore some folder/files that not nessessory
```
---

## Screenshot
![Power BI Image screenshot](./images/dashboard_screenshots.png)