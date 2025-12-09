# 📘 **Insurance Analytics – End-to-End Data Engineering & BI Project**

## 👤 **Author:** Sonu Raghuwanshi

### Tools: **Excel | MySQL | SQLAlchemy | Python | Pandas | Seaborn | Statsmodels | Power BI**

---

# 📌 **Project Overview**

This project presents a complete **end-to-end data analytics workflow** for an Insurance Company (Aegis Life Insurance).
The goal is to transform raw datasets into business insights through structured data modeling, Python-based exploration, statistical validation, and interactive dashboards.

This project demonstrates hands-on capability in:

* Data Cleaning & Preprocessing (Excel)
* Relational Database Design (SQL)
* Data Extraction & Transformation (Python)
* Exploratory Data Analysis (EDA)
* Statistical Analysis (T-test, ANOVA, Chi-Square, Correlation)
* Feature Engineering
* Dashboard Development (Power BI)
* Business Insights & Strategic Recommendations

---

# 🗂️ **Project Structure**

```
├── Excel_Data/
│   ├── customer_master.xlsx
│   ├── policy_details.xlsx
│   ├── claim_history.xlsx
│   ├── agents_info.xlsx
│   └── customer_feedback.xlsx
│
├── SQL/
│   ├── schema.sql
│   ├── relationships.sql
│   └── data_load_scripts.sql
│
├── Python/
│   ├── data_connection.ipynb
│   ├── data_cleaning.ipynb
│   ├── EDA.ipynb
│   ├── statistical_tests.ipynb
│   └── feature_engineering.ipynb
│
├── PowerBI/
│   ├── Executive_Dashboard.pbix
│   └── Regional_Manager_Dashboard.pbix
│
└── README.md   ← (You are here)
```

---

# 🔧 **Technologies & Skills Used**

### **Excel**

* Data cleaning, transformation & formatting
* Exploratory summaries & pivot tables
* Preparing CSVs for SQL ingestion

### **MySQL**

* Designing a normalized relational schema
* Primary key, foreign key & CHECK constraints
* Establishing data integrity
* Loading large datasets & running validations

### **Python**

* Data extraction via SQLAlchemy
* EDA using Pandas, Matplotlib, Seaborn
* Feature engineering (policy duration, risk groups, claim counts)
* Missing value handling
* Statistical tests (T-Test, ANOVA, Chi-Square, Correlation)

### **Power BI**

* Executive and Regional Manager dashboards
* Interactive KPIs and visualizations
* Star-schema modeling
* DAX measures: Approval Rate, Fraud Ratio, Loss Ratio
* Trend analysis, product mix, agent performance insights

---

# 📊 **Key Insights from the Project**

### **1. Claim Amount > Annual Premium**

Claim payouts are significantly higher than collected premiums across all regions → potential underpricing or underwriting issues.

### **2. Risk Score Does Not Predict Claim Severity**

Correlation = –0.016 → current risk scoring model is ineffective.

### **3. Product Profitability Varies Greatly**

Property Insurance shows the highest claim pressure → least profitable.

### **4. Agent Productivity Is Skewed**

Top 10% agents outperform others by 2–3× → opportunity for targeted training.

### **5. Statistical Tests Show No Significant Differences**

* No difference in claims between smokers vs non-smokers
* Region does not impact claim severity
* Claim type does not influence claim status

---

# 📈 **Dashboards**

### **Executive Dashboard**

* Total Claims, Avg Claim Amount
* Total Premium
* Approval Rate, Fraud Ratio
* Gender distribution, claim trend
* Agent performance, product segmentation

### **Regional Manager Dashboard**

* Region-wise premium vs claim amount
* Region → Agent drill-down
* Risk score segmentation
* Sliders for region, product, status

---

# 🧪 **Statistical Analysis Summary**

| Test            | Purpose                        | Result                       |
| --------------- | ------------------------------ | ---------------------------- |
| **T-Test**      | Compare smokers vs non-smokers | Not significant (p = 0.0597) |
| **ANOVA**       | Claim variation across regions | Not significant              |
| **Chi-Square**  | Claim type vs claim status     | Independent                  |
| **Correlation** | Risk score vs claim amount     | r = –0.016 (no relation)     |

---

# 🎯 **Strategic Recommendations**

### **1. Redesign Risk Scoring & Pricing**

Re-build risk model using additional variables such as fraud flags, claim frequency, policy duration.

### **2. Improve Property Insurance Product**

Introduce deductibles, adjust premium bands, refine underwriting rules.

### **3. Boost Agent Performance**

Train low-performing agents using top-performer behavior patterns and incentive-based goals.

---

# 🏁 **Conclusion**

This project demonstrates a complete real-world analytics workflow —
from raw data → database → Python analysis → dashboards → insights → business recommendations.

It showcases readiness for roles such as:

* **Data Analyst**
* **Business Analyst**
* **Power BI Developer**
* **SQL/Python Analyst**

---

# 📬 **Contact**

If you find this project interesting or want to collaborate:

**LinkedIn:** [https://www.linkedin.com/in/sonu-raghuwanshi]

---
