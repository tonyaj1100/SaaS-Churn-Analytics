# 📊 SaaS Churn & MRR Analytics

**Author:** Tony Antony | PL-300 Certified Data Analyst

## 📌 The Business Problem
A SaaS company was losing recurring revenue across various software tiers without a clear early-warning system. The executive team needed to understand if they could predict and prevent churn *before* the client actually clicked cancel, and exactly how much Monthly Recurring Revenue (MRR) was at risk.

This project is an end-to-end data analytics pipeline designed to ingest monthly application logs, track customer engagement patterns, and prescribe actionable Customer Success and Product strategies to save at-risk accounts.

![Executive Dashboard](Page_1.png)

## 🛠️ The Tech Stack & Architecture
* **Python (Pandas, NumPy):** Engineered a 24-month, 40,000-record synthetic dataset to simulate realistic SaaS user behavior and login drop-offs. Handled data cleaning and anomaly resolution for system glitches.
* **PostgreSQL:** Migrated flat files into a fully normalized Periodic Snapshot Star Schema (Fact and Dimension tables) via terminal CLI for optimized historical trend querying without data duplication.
* **Power BI:** Built a 3-page interactive cinematic dark-mode application using advanced Semi-Additive DAX to calculate 'Current Active MRR' and engineered dynamic cohort timelines to reveal the "Login Death Spiral."

## ⚙️ The Data Pipeline Workflow

### 1. Data Generation & ETL (Python)
Instead of using clean, static datasets, I engineered realistic business logic:
* Assigned baseline login frequencies and engineered a compound engagement drop-off penalty for clients approaching their cancellation date.
* **Data Maturity Decision:** Resolved synthetic anomalies like negative logins using `.abs()` rather than deleting rows, mapped text inputs to integer IDs for clean dimension modeling, and engineered a categorical binary `Churn Flag` to protect total revenue tracking while enabling cohort analysis.

### 2. Data Warehousing (SQL)
Loaded the cleaned dataset into a PostgreSQL database and modeled it into a Star Schema:
* `fact_monthly_mrr_snapshots` (40,000+ rows recording the exact state of every user on the last day of the month)
* `dim_clients` (Company names, industry, and signup dates)
* `dim_software_tiers` (Basic, Pro, Enterprise pricing logic)

### 3. Business Intelligence & UI/UX (Power BI)
Developed the "SaaS Retention Hub" featuring:
* **Custom DAX Metrics:** `Current Active MRR`, `Login Drop %`, `Months Until Churn`
* **App-like UI:** Custom AI-generated glassmorphism layout, dynamic page navigation, and conditional formatting (clients with a >40% MoM login drop automatically trigger Crimson Red alerts).

## 💡 Key Insights Discovered
1. **The Financial Threat:** The business has lost **$98,740.00 in recurring revenue** tied directly to clients who quietly disengaged from the platform over time.
2. **The Root Cause (The Login Death Spiral):** By aligning users to a "Months Until Churn" timeline rather than a calendar date, I isolated that user engagement consistently **plummets by up to 90%** in the 60-90 days preceding a cancellation.
3. **The Power User Anomaly:** High-value Enterprise clients with excellent 6-month historical login averages were masking sudden, drastic 30-day drop-offs, blinding standard executive reporting.

## 🚀 Prescriptive Action Plan
Based on the data, I recommend the following immediate business interventions:
* **Customer Success Intervention:** Set up a webhook between the app database and the CRM. Auto-trigger "High Risk" tickets for Enterprise/Pro clients experiencing a >40% MoM drop in average logins, forcing an executive check-in before the cancellation window closes.
* **Product Strategy Shift:** High churn in the 'Basic' tier suggests poor initial product adoption. Mandate a 3-step onboarding sequence to unlock advanced features, forcing early habit formation right after purchase.
* **Sales Data Governance:** High churn in "Unspecified" industries implies low-intent, rushed sales closures. Enforce "Industry" as a strictly required CRM field at the point of sale so marketing can stop buying ads in low-retention verticals.
