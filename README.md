# Customer-Churn-Analysis

## Project Overview

This project focuses on analyzing customer churn behavior to identify patterns associated with customer cancellations, subscription plans, customer satisfaction, and revenue at risk.

The analysis was performed using Python libraries such as Pandas, NumPy, Matplotlib, and Seaborn. SQLite was used as the database source for retrieving customer, subscription, and support data.

The primary objective is to understand customer churn and generate meaningful business insights that can support customer retention strategies.

## Business Problem

Customer churn is an important challenge for subscription-based businesses. Losing customers can negatively impact revenue and long-term business growth.

This project explores the following business questions:

- What is the overall customer churn rate?
- Which subscription plan has the highest churn rate?
- How does customer retention compare with churn?
- How much revenue is at risk due to customer cancellations?
- Are customer support escalations associated with churn?
- What patterns can be identified across different customer segments?

## Tools & Technologies

- Python
- Pandas – Data cleaning, transformation, and analysis
- NumPy – Numerical calculations and feature engineering
- Matplotlib – Data visualization
- Seaborn – Statistical visualization
- SQLite – Database connectivity and data retrieval
- Jupyter Notebook – Development environment

## Dataset Description

The project contains three relational datasets:

| Table           | Description                                                |
| --------------- | ---------------------------------------------------------- |
| db_customer     | Customer demographic information                           |
| db_subscription | Subscription details, charges, CLTV, and churn information |
| db_support      | Customer complaints, escalations, and satisfaction scores  |

The datasets were connected using `customerid`.

## Project Workflow

### 1. Data Loading

- Connected to the SQLite database.
- Retrieved data from three tables.
- Loaded the tables into Pandas DataFrames.

### 2. Data Cleaning

- Renamed columns for better readability.
- Removed unnecessary columns such as `interests` and `pincode` from the customer DataFrame.
- Handled missing values.
- Converted date columns into datetime format.
- Standardized categorical values.
- Removed unnecessary columns from the support dataset.

### 3. Data Integration

- Merged customer, subscription, and support datasets using `customerid`.
- Identified and handled duplicate customer records in the support dataset.
- Created a consolidated dataset for analysis.

### 4. Feature Engineering

- Created a churn flag based on cancellation dates.
- Calculated customer tenure.
- Categorized customers into Low, Medium, and High churn-risk groups.
- Created additional variables for analysis.

### 5. Exploratory Data Analysis (EDA)

Performed analysis to understand:

- Overall churn and retention rates.
- Churn across subscription plans.
- Monthly churn trends.
- Customer tenure.
- Revenue at risk.
- Support escalations and customer satisfaction.
- Correlation between selected variables.

### 6. Data Visualization

Created visualizations using Matplotlib and Seaborn to identify patterns and communicate findings.

## Key Performance Indicators (KPIs)

| Metric                      |        Result |
| --------------------------- | ------------: |
| Total Customers             |            21 |
| Churn Rate                  |        28.57% |
| Retention Rate              |        71.43% |
| Average Revenue Per User    |         18.85 |
| Average Customer Tenure     | 1,590.86 days |
| Revenue at Risk             |         73.94 |
| Escalation Rate             |        19.05% |
| Average Complaints Per User |          0.33 |

## Key Findings

1. The overall customer churn rate is 28.57%, while the retention rate is 71.43%.

2. The Basic subscription plan has the highest churn rate at 60%.

3. The Premium subscription plan has the lowest churn rate at 14.29%.

4. The Standard subscription plan has a churn rate of 22.22%.

5. The analysis identified 73.94 in monthly charges associated with churned customers as revenue at risk.

6. The customer support escalation rate is 19.05%.

7. The correlation between support escalations and churn was calculated as 0.47. This indicates a positive association in the analyzed sample, not proof of causation.

## Chart's Screenshots

<img width="952" height="403" alt="Screenshot 2026-12-14 190434" src="https://github.com/user-attachments/assets/f42cb720-28b6-496d-b3cf-dbcc7ab45412" />
<img width="710" height="506" alt="Screenshot 2026-12-14 190504" src="https://github.com/user-attachments/assets/c3ecc489-7bd3-4a42-a6a1-468b678aca9d" />
<img width="1272" height="497" alt="Screenshot 2026-12-14 190535" src="https://github.com/user-attachments/assets/7cb814c9-dd4b-4589-b855-3570e6e6f686" />
<img width="841" height="635" alt="Screenshot 2026-12-14 190640" src="https://github.com/user-attachments/assets/0f7b715a-6c7b-4e57-9d06-6ded2771cade" />
<img width="801" height="637" alt="Screenshot 2026-12-14 190708" src="https://github.com/user-attachments/assets/eb713b51-82a7-430a-8b95-48baa136527b" />
<img width="840" height="842" alt="Screenshot 2026-12-14 190848" src="https://github.com/user-attachments/assets/e46f12e6-75a3-4ba1-8f39-e9274f527873" />
<img width="1317" height="418" alt="Screenshot 2026-12-14 190936" src="https://github.com/user-attachments/assets/3e8fc273-fc7a-41c4-bb4a-c4e547b840a5" />


## Project Structure

```text
Customer-Churn-Analysis/
│
├── data/
│   └── exported_churn_data.csv
│
├── notebooks/
│   └── Churn_Analysis.ipynb
│
├── README.md
│
└── requirements.txt
```

## How to Run the Project

1. Clone this repository:

   ```bash
   git clone <your-repository-url>
   ```

2. Navigate to the project directory:

   ```bash
   cd Customer-Churn-Analysis
   ```

3. Install the required libraries:

   ```bash
   pip install -r requirements.txt
   ```

4. Open Jupyter Notebook:

   ```bash
   jupyter notebook
   ```

5. Open `Churn_Analysis.ipynb` and run the cells.

## Limitations

- The dataset contains only 21 unique customers, which limits the generalizability of the findings.
- The analysis is descriptive and does not establish causal relationships.
- The results should be validated using a larger dataset before making business decisions.

## Future Improvements

- Perform deeper SQL-based analysis using JOINs, CTEs, and window functions.
- Build an interactive dashboard using Power BI.
- Analyze customer churn patterns using a larger dataset.
- Explore predictive modeling for churn prediction.

## Author

**Suraj Sahani**

Email - surajsahani70521@gmail.com

Aspiring Data Analyst

Skills: Python | Pandas | NumPy | SQL | Data Analysis | Data Visualization
