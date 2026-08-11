# E-commerce Database & Analytics System (agro-shop)

An end-to-end data project designed for a mid-sized agricultural e-commerce store. This repository contains the relational database architecture, Business Intelligence reporting, and Machine Learning recommendation systems.

## 🛠️ Tech Stack
* **Database:** MySQL (3NF, Triggers, Views, Events)
* **Data Analytics & ML:** Python (Pandas, Matplotlib, Scikit-learn)
* **Business Intelligence:** MS Excel (ODBC connection for dynamic dashboards)

## 📊 Project Highlights
1. **Relational Database Architecture:** Designed an automated SQL backend covering the full order lifecycle, featuring auto-pricing, inventory management, and automated discounts.
2. **Business Intelligence:** Created a dynamic invoicing and reporting dashboard pulling live data.
3. **Machine Learning:** 
   * **Customer Segmentation:** Applied K-Means Clustering to group customers into 3 distinct purchasing profiles.
   * **Market Basket Analysis:** Built a recommendation engine identifying cross-selling SKU opportunities.

## 📂 Repository Structure
* `/agroshop.sql`: Contains the schema, views, and triggers.
* `/analytics`: Jupyter notebook (`analytics.ipynb`) with data visualizations, KPI extraction (e.g., Average Order Value), and ML models.
* `/Invoices`: The dynamic Excel invoicing tool.
* `/reports`: The comprehensive technical report (Greek).

## 🚀 How to Run
1. Execute the SQL scripts in `/sql_database` to recreate the schema and procedures.
2. Ensure you have Python installed and run the Jupyter notebook for the ML analytics.
