# 🚀 End-to-End Azure Data Engineering Project — AdventureWorksLT2022

This repository showcases a complete **Azure Data Engineering pipeline**, integrating **on-premises SQL Server**, **Azure Data Factory**, **Azure Databricks**, **Azure Synapse Analytics**, and **Power BI**, following the **Medallion Architecture (Bronze → Silver → Gold)**.

---

## 🧱 Project Overview

The goal of this project is to build an end-to-end data platform that:

- Extracts data from an **on-premises SQL Server (AdventureWorksLT2022)**  
- Loads and transforms it through **Azure Data Factory** and **Azure Databricks**  
- Stores the curated data in **Azure Data Lake Gen2** across three layers  
- Exposes **Gold data models in Azure Synapse**  
- Visualizes business insights in **Power BI**

This project demonstrates how to design and deploy a modern cloud data pipeline suitable for **CRM and sales analytics**.

---

## 🖥️ System Architecture

![System Architecture](images/system_architecture.png)

---

## 🏗️ Medallion Architecture

| Layer | Description |
|--------|-------------|
| **Bronze** | Raw ingested data from SQL Server stored in ADLS Gen2. |
| **Silver** | Cleaned and standardized data (handled nulls, renamed columns, added derived fields). |
| **Gold** | Business-ready dimension and fact tables optimized for analytics. |

---

## ⚙️ Data Flow Summary

### **Ingestion (ADF + Integration Runtime)**
- Connects securely to the on-prem SQL Server through a **self-hosted integration runtime**.  
- Extracts data into the **Bronze layer** in Azure Data Lake Storage Gen2.

### **Transformation (Databricks)**
- **Bronze → Silver**: Cleans data, handles nulls, unifies schema, adds date fields.  
- **Silver → Gold**: Builds analytics-ready tables (`fact_sales`, `dim_customer`, `dim_product`).

### **Presentation (Synapse + Power BI)**
- Synapse exposes **Gold data** using stored procedures and external tables.  
- Power BI connects via **DirectQuery** for up-to-date analytics.

---

## 🧩 Components Used

| Component | Purpose |
|------------|----------|
| **SQL Server (On-Prem)** | Source database (AdventureWorksLT2022) |
| **Integration Runtime** | Bridge for on-prem → ADF connection |
| **Azure Data Factory** | Ingestion pipelines |
| **Azure Databricks** | Transformation logic (PySpark) |
| **Azure Data Lake Gen2** | Multi-layered data storage |
| **Azure Synapse Analytics** | Analytical serving layer |
| **Power BI** | Visualization and interactive dashboards |

---

## 📊 Azure Data Factory & Synapse Visuals

### 🧩 ADF Pipeline Graph
![ADF Pipeline Graph](images/adf_pipeline.png)

### 🧠 Synapse Architecture View
![Synapse Architecture](images/synapse_view.png)

---

## 🪄 Databricks Transformation Highlights

### **Bronze → Silver**
- Standardized column naming.    
- Removed unnecessary fields.   
- Used file-level locking to prevent concurrent writes.

### **Silver → Gold**
- Built dimension and fact tables:
  - `dim_customer`
  - `dim_product`
  - `fact_sales`
- Joined Silver tables for enriched, business-ready datasets.

---

## 🧠 Azure Synapse Integration

- Created **stored procedures** to refresh Gold tables.  
- Defined **external tables** referencing ADLS Gold folders.  
- Enabled **direct Power BI connections** for analysis.

---

## 📈 Power BI Dashboard


![Power BI Dashboard](images/powerbi_dashboard.png)

### **Dashboard Features**
- Donut chart showing sales by **customer title**.  
- KPI cards displaying **total number of products**.  
- Slicers for **Title** and **Product Category** filters.  
- Fully interactive — relationships link `fact_sales`, `dim_customer`, and `dim_product`.

---

## 📂 Repository Structure

```
azure-data-pipeline-adventureworks/
│
├── README.md
├── data/
│   └── AdventureWorksLT2022.bak
│
├── databricks/
│   ├── 01_ storage mount
│   ├── 02.01_ bronze to silver
│   ├── 02.02_ bronze to silver
│   └── 03_ silver to gold
│
├── sql/
│   ├── create_user_login.sql
│   └── insert_values_db.sql
│
├── synapse/
│   └── external_tables.sql
│
├── images/
│   ├── adf_pipeline.png
│   ├── synapse_view.png
│   ├── powerbi_dashboard.png
│   └── system_architecture.png
│
└── .gitignore
```

---

## ⚡ How to Reproduce

### **1. Set up Self-Hosted Integration Runtime**
- Download from ADF Integration Runtime panel.  
- Register using the ADF key.  
- Allow firewall port (default: **8060**).

### **2. Create Linked Services**
- SQL Server (on-prem)  
- Azure Data Lake Storage Gen2  
- Azure Databricks workspace

### **3. Run Databricks Notebooks**
- `02.02_ bronze to silver.ipynb`  
- `03_ silver to gold.ipynb`

### **4. Deploy Synapse SQL scripts**
- Run scripts under `/synapse` to create stored procedures.

### **5. Connect Power BI**
- Use Synapse connection for **DirectQuery mode**.  
- Import relationships between `fact_sales`, `dim_customer`, and `dim_product`.

---

## 🧰 Tools & Technologies

- Azure Data Factory  
- Azure Databricks (PySpark)  
- Azure Data Lake Gen2  
- Azure Synapse Analytics  
- Power BI  
- SQL Server 2022  

---

## 🏁 Future Enhancements
 
- Implement **DataOps CI/CD** via Azure DevOps.  
- Add **real-time streaming ingestion** with Event Hub.  
- Expand Power BI dashboard with more KPIs.

---

