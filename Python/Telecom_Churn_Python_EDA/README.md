# 🐍 Telecom Customer Churn Analysis (Python Exploratory Data Analysis)

An end-to-end **Python Exploratory Data Analysis (EDA)** project investigating customer retention, revenue loss, and churn drivers across **7,043 telecom customers** and **38 features** using `Pandas`, `Matplotlib`, and `Seaborn`.

---

## 📊 Executive Dashboard Preview (Built with Python)
![Telecom Customer Churn Executive Dashboard](churn_dashboard_summary.png)

---

## 🎯 Business Problem & Objectives
Customer acquisition is significantly more expensive than customer retention. With **26.54%** of customers churning—representing **$3.68M in lost total revenue**—this analysis answers:
1. What is the overall churn rate and financial impact?
2. How do contract type and customer tenure affect churn risk?
3. What are the top stated reasons customers leave?
4. How do monthly charges and numerical features correlate with churn?

---

## 🔍 Key Business Insights
* **High Financial Impact:** **1,869 out of 7,043 customers (26.54%)** churned, resulting in **$3,684,459.82** in lost revenue.
* **Month-to-Month Risk:** Customers on **Month-to-Month** contracts have a **45.8% churn rate**, compared to just **10.7%** on One-Year and **2.5%** on Two-Year contracts.
* **First-Year Danger Zone:** Nearly half (**47.4%**) of customers in their first **0–12 months** churn, dropping steadily to **9.5%** for 49–72 month customers.
* **Top Churn Drivers:** The #1 and #2 reasons are competitor advantages (**"Competitor had better devices"** and **"Competitor made better offer"**), while **#3 is internal ("Attitude of support person")**—a directly actionable service issue.

---

## 💡 Actionable Business Recommendations
1. **Contract Migration Incentives:** Offer discounted upgrades or loyalty perks to move high-risk **Month-to-Month** users (45.8% churn) onto 1-year or 2-year plans.
2. **First-Year Onboarding Program:** Introduce a 90-day and 6-month check-in program with targeted retention offers during the critical **0–12 month** window (47.4% churn).
3. **Customer Support Training:** Address the #3 churn driver (**"Attitude of support person"**) through targeted customer service coaching and quality audits.

---

## 🛠️ Python Skills & Libraries Used
* **Data Manipulation (`pandas`, `numpy`):** Missing value imputation based on service logic, duplicate checks, feature engineering (`Is_Churned`, `pd.cut` tenure bins), and groupby aggregations.
* **Data Visualization (`matplotlib`, `seaborn`):** Multi-panel bar charts with data labels, horizontal reason rankings, distribution plots, and correlation heatmaps.

---

## 📁 Project Files
* `Telecom_Customer_Churn_EDA.ipynb` — Complete Jupyter/Colab notebook with data cleaning, visualizations, and insights.
* `churn_dashboard_summary.png` — Executive summary dashboard generated directly in Python (`Matplotlib` & `Seaborn`).
* `telecom_customer_churn.csv` — Raw dataset (7,043 rows × 38 columns).
* `README.md` — Project summary, key findings, and business recommendations.

---

## 👤 Author
* **Madhushika Shehani**  
* Aspiring Data Analyst
