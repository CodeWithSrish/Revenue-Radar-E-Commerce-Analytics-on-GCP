# 📡 Revenue Radar
### End-to-End Revenue Intelligence Platform | Brazilian E-Commerce Analytics

> *Transforming 100K+ raw transactions into actionable business intelligence using Google Cloud Platform*

---

## 🚀 Live Dashboard

[![Looker Studio](https://img.shields.io/badge/Looker%20Studio-View%20Dashboard-4285F4?style=for-the-badge&logo=googleanalytics&logoColor=white)](https://lookerstudio.google.com)
[![BigQuery](https://img.shields.io/badge/BigQuery-Cloud%20Data%20Warehouse-669DF6?style=for-the-badge&logo=googlebigquery&logoColor=white)](https://cloud.google.com/bigquery)
[![Dataset](https://img.shields.io/badge/Dataset-Olist%20Brazilian%20E--Commerce-20BEFF?style=for-the-badge&logo=kaggle&logoColor=white)](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

---

## 📊 Key Business Metrics (At a Glance)

| Metric | Value |
|--------|-------|
| 💰 Total Revenue | **R$ 15,843,553.24** |
| 📦 Total Orders | **99,441** |
| 🚚 Avg. Delivery Time | **12.09 Days** |
| ⚠️ Delay Rate | **7.87%** |

---

## 🧠 What This Project Does

**Revenue Radar** is a full-stack data analytics pipeline built on Google Cloud Platform that ingests, cleans, models, and visualizes transactional data from Brazil's largest e-commerce marketplace, Olist.

It answers the questions every business leader actually cares about:
- *Where is revenue coming from — and where is it leaking?*
- *Which customers drive disproportionate value?*
- *Is delivery performance hurting customer trust?*

---

## 🏗️ Architecture

```
Raw Data (Kaggle)
        │
        ▼
┌───────────────────┐
│  Google BigQuery  │  ← Cloud Data Warehouse
│                   │
│  01 Data Cleaning │  ← Timestamp normalization, feature engineering
│  02 Revenue Agg.  │  ← Order-level revenue computation
│  03 Master Table  │  ← Unified fact table with joins + segmentation
│  04 Analysis      │  ← Business KPI queries
└────────┬──────────┘
         │
         ▼
┌───────────────────┐
│  Looker Studio    │  ← Interactive Business Dashboard
│                   │
│  Revenue Trends   │
│  Geo Analysis     │
│  Delivery Metrics │
│  Customer Segments│
└───────────────────┘
```

---

## 🛠️ Tech Stack

| Layer | Technology |
|-------|-----------|
| **Cloud Platform** | Google Cloud Platform (GCP) |
| **Data Warehouse** | BigQuery |
| **Query Language** | SQL (Standard SQL) |
| **Visualization** | Looker Studio |
| **Dataset** | Olist Brazilian E-Commerce (Kaggle) |

---

## 📁 SQL Pipeline — Step by Step

### `01_data_cleaning.sql` — Foundation Layer
- Normalizes all `TIMESTAMP` fields from raw string formats
- Engineers delivery duration (`TIMESTAMP_DIFF`) directly in SQL
- Extracts temporal features: year, month name, month number
- Produces `clean_orders` and `clean_order_items` tables

### `02_revenue_analysis.sql` — Revenue Aggregation
- Computes `total_item_value = price + freight_value` per line item
- Aggregates to order level: total revenue + item count
- Outputs `order_revenue` table as a clean revenue grain

### `03_master_table.sql` — Single Source of Truth
- Joins orders ↔ customers ↔ revenue into `master_orders`
- Adds delivery performance labels: `On Time`, `Delayed`, `Not Delivered`
- Implements value segmentation: `High`, `Medium`, `Low` order tiers
- Builds `customer_segments` for RFM-style customer classification

### `04_analysis.sql` — Business Intelligence Queries
- Total revenue, AOV, and order volume KPIs
- Monthly revenue trends (time series)
- Geographic revenue breakdown by Brazilian state
- Customer segmentation distribution
- Top 10 highest-value customers

---

## 📈 Dashboard Highlights

### Revenue Analysis
- **São Paulo (SP)** dominates with ~R$6M in revenue — 3x the next state
- Revenue growth trend visible from late 2017 through mid-2018
- Clear Black Friday spike visible in November 2017

### Delivery Performance
- **7.87% delay rate** across 99K+ orders
- States like **AL, MA, PI** show the highest delay rates (>20%)
- Average delivery time of 12 days with room for logistics optimization

### Customer Segmentation
- Majority of orders fall in the **Low & Medium Value** segments
- **High Value** orders (>R$500) represent a premium revenue opportunity
- Customer segment table enables targeted retention strategies

---

## 💡 Business Insights Uncovered

1. **Geographic Concentration Risk** — Top 3 states (SP, RJ, MG) account for the majority of revenue. Expanding to underserved states is a growth lever.

2. **Delivery ≠ Delight** — Northern states face systemic delays. Improving last-mile logistics in AL, MA, and PI could meaningfully improve NPS.

3. **High-Value Customer Opportunity** — A small percentage of customers drive outsized revenue. A loyalty program targeting this segment could significantly improve LTV.

4. **Seasonal Spikes Are Real** — Revenue spikes are predictable. Inventory and staffing can be planned proactively around these windows.

---

## 📂 Repository Structure

```
revenue-radar/
│
├── sql/
│   ├── 01_data_cleaning.sql       # Raw → clean tables
│   ├── 02_revenue_analysis.sql    # Revenue aggregation
│   ├── 03_master_table.sql        # Master fact table + segments
│   └── 04_analysis.sql            # KPI & business queries
│
├── dashboard/
│   └── Revenue_Radar.pdf          # Dashboard screenshot
│
└── README.md
```

---

## ⚙️ How to Reproduce

1. **Download the dataset** from [Kaggle — Olist Brazilian E-Commerce](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

2. **Upload to BigQuery**
   - Create a GCP project
   - Create a dataset named `olist_ecommerce`
   - Upload all CSVs as tables (auto-detect schema)

3. **Run SQL scripts in order**
   ```
   01_data_cleaning.sql  →  02_revenue_analysis.sql  →  03_master_table.sql  →  04_analysis.sql
   ```

4. **Connect Looker Studio**
   - Add BigQuery as a data source
   - Point to `master_orders` and `customer_segments`
   - Recreate charts or import the dashboard template

---

## 🙋 About Me

I'm a data analyst passionate about turning messy data into decisions that move the needle. This project demonstrates my ability to own the full analytics pipeline — from raw ingestion to executive-ready dashboards.

If you're building a data team and need someone who can think in both SQL and business outcomes, let's talk.

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](#)
[![Email](https://img.shields.io/badge/Email-Reach%20Out-EA4335?style=for-the-badge&logo=gmail&logoColor=white)](#)

---

*Built with ☁️ GCP · 🔍 BigQuery · 📊 Looker Studio*
