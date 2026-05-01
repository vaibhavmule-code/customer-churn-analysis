# 📊 Customer Behavior Analysis & Churn Prediction

## 🔍 Overview

This project analyzes customer shopping behavior and predicts churn using machine learning, SQL, and data visualization techniques.

## 🎯 Objective

* Identify customers likely to churn
* Analyze revenue and purchasing patterns
* Provide actionable business insights

---

## 🛠️ Tools & Technologies

* Python (Pandas, NumPy, Scikit-learn)
* PostgreSQL (pgAdmin)
* Power BI
* Machine Learning (Logistic Regression)

---

## 📁 Project Structure

```
customer-churn-analysis/
│
├── data/
├── notebooks/
├── sql/
├── dashboard/
├── src/
├── README.md
├── requirements.txt
```

---

## ⚙️ Workflow

1. Data Cleaning & Preprocessing
2. Feature Engineering (Churn, Segmentation)
3. SQL-Based Business Analysis
4. Machine Learning Model
5. Dashboard Visualization

---

## 🤖 Machine Learning Model

* Model: Logistic Regression
* Features: Age, Purchase Amount, Review Rating, Purchase Frequency
* Target: Churn (engineered)

---

## 📊 SQL Analysis

Performed advanced analysis using PostgreSQL:

* Aggregations (SUM, AVG)
* Subqueries
* Window Functions (ROW_NUMBER)
* Customer segmentation using CASE
* Churn analysis queries

---

## 📈 Key Insights

* Customers with low purchase frequency and low ratings are more likely to churn
* Subscribers generate higher revenue than non-subscribers
* Discount usage influences customer spending behavior
* Loyal customers contribute significantly to total revenue

---

## 🔥 Churn Insights

* Customers with low review ratings show higher churn rates
* Occasional buyers churn more than frequent buyers
* Non-subscribed customers are more likely to churn
* Certain age groups contribute more to churn

---

## 📊 Dashboard

![Dashboard](dashboard/dashboard.png)

---

## 🚀 Future Improvements

* Implement advanced models (Random Forest, XGBoost)
* Deploy model using Flask or Streamlit
* Integrate real-time data pipeline

---

## 📌 Note

Churn was engineered using behavioral rules due to absence of explicit churn labels.

---

## 👤 Author

Vaibhav Mule
Aspiring Data Analyst / Data Engineer
