 HR Analytics: Employee Attrition & Workforce Dashboard (Multi-Page Power BI)

A 2-Page Interactive Power BI Dashboard analyzing workforce demographics, compensation, and key drivers of employee attrition across 1,470 employees and 35 HR attributes (IBM HR Analytics dataset).

---

Dashboard Previews

Page 1: Workforce & Attrition Overview
![HR Workforce Overview](overview_preview.png)

Page 2: Attrition Risk & Drivers
![HR Attrition Risk & Drivers](attrition_risk_preview.png)

---

Business Objectives
Employee turnover is costly for organizations in terms of recruitment, onboarding, and lost institutional knowledge. This report helps HR leadership answer:
1. What is the overall workforce size, attrition count, and attrition rate?
2. Which departments, age groups, and education fields experience the highest turnover?
3. How do OverTime , Job Satisfaction, Tenure, and Job Role ,impact attrition risk?

---

Key Business Insights
* Overall Attrition:237 out of 1,470 employees (16.12%) left the company, leaving 1,233 active employees with an average monthly income of $6,502.93.
* OverTime is a Major Risk Driver:Employees working OverTime experience roughly 3× higher attrition (~30.5%) compared to non-overtime employees (~10.4%).
* First-Year Retention Drop:Attrition spikes sharply within the first 1–2 years at the company (`YearsAtCompany` Area Chart) and is highest among employees Under 30 and 30–39.
* High-Risk Job Roles:Sales Representatives and Laboratory Technicians have the highest attrition rates, while **Research Directors and Managers have the lowest turnover.
* Job Satisfaction Impact: Employees with the lowest job satisfaction score (`1`) show the highest attrition rate compared to highly satisfied employees (`4`).

---

Actionable HR Recommendations
1. OverTime Workload Balancing: Audit teams with chronic overtime—especially in Sales and R&D Lab roles—to redistribute workloads or hire targeted support.
2. Early-Tenure Onboarding & Mentorship: Strengthen 90-day and 1-year check-ins for new hires (`0–2 Years`) and younger employees (`Under 30`) to reduce early-stage turnover.
3. Role-Specific Retention & Compensation Review:Review career progression and compensation benchmarks for Sales Representatives and Laboratory Technicians.

---

Power BI & Technical Skills Demonstrated
* Power Query (ETL): Created custom `Age Group` buckets (`Under 30`, `30-39`, `40-49`, `50+`) using Conditional Columns.
* DAX Measures:
  * `Total Employees = COUNTROWS(...)`
  * `Attrition Count = CALCULATE(COUNTROWS(...), [Attrition] = "Yes")`
  * `Attrition Rate % = DIVIDE([Attrition Count], [Total Employees], 0)`
  * `Active Employees = [Total Employees] - [Attrition Count]`
  * `Avg Monthly Income = AVERAGE(...[MonthlyIncome])`
* Multi-Page UX & Navigation: Built a 2-page report (`Overview` & `Attrition Risk`) connected via Page Navigator buttons, Treemap, Donut chart, Area chart, and synchronized `Department` slicers.

---

 Project Files
* `HR_Analytics_Dashboard.pbix` — Complete multi-page Power BI Desktop workbook.
* `overview_preview.png` — Screenshot of Page 1 (`Overview`).
* `attrition_risk_preview.png` — Screenshot of Page 2 (`Attrition Risk`).
* `WA_Fn-UseC_-HR-Employee-Attrition.csv` — Source HR dataset (1,470 rows × 35 columns).
* `README.md` — Project documentation, insights, and recommendations.

---

 Author
* Madhushika Shehani  
* Aspiring Data Analyst
