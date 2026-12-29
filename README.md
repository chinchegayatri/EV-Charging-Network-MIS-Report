# ⚡ EV Charging Network — Executive MIS Report

## 📌 Project Overview
This project analyzes operational performance, revenue distribution, demand patterns, and billing anomalies across an Electric Vehicle (EV) charging network spanning five major US city hubs. Using **SQL** for data aggregation and anomaly detection alongside **Microsoft Excel** for executive reporting, this dashboard provides stakeholders with clear visibility into network utilization and revenue leakage.

---
## 📸 Executive MIS Dashboard
![EV Charging Network Dashboard](dashboard_preview.png)


## 🎯 Business Objectives
The analysis answers five core operational and financial questions:
1. **Network Performance:** What are the overall session counts, total energy delivered (kWh), gross revenue (USD), and average session durations?
2. **City Hub Contribution:** Which locations lead in revenue generation, energy consumption, and average ticket size?
3. **Charger Infrastructure Comparison:** How do DC Fast Chargers, Level 1, and Level 2 chargers compare in charging power (kW), duration, and total revenue?
4. **Demand Distribution:** What are the peak versus off-peak charging periods across the day?
5. **Revenue & Hardware Audit:** Which city hubs experience zero-energy (`0 kWh`) charging sessions that still generate customer charges (indicating potential hardware faults or billing glitches)?

---

## 📊 Key Metrics & Findings

### 1. Executive KPIs
* **Total Charging Sessions:** `1,320`
* **Total Energy Delivered:** `53,474.19 kWh`
* **Total Gross Revenue:** `$29,767.78`
* **Average Charging Duration:** `2.27 hours`
* **Audit Alerts (Zero-kWh Billed Sessions):** `66 sessions` (`$1,519.08` in potential billing/hardware anomalies)

### 2. City Hub Performance
| City Hub | Total Sessions | Energy Consumed (kWh) | Revenue (USD) | Avg Ticket Size (USD) | Zero-kWh Alerts |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **Los Angeles** | 297 | 11,507.73 | \$6,694.81 | \$22.54 | 19 |
| **San Francisco** | 264 | 10,497.37 | \$5,806.65 | \$21.99 | 15 |
| **Houston** | 262 | 11,031.49 | \$5,788.71 | \$22.09 | 12 |
| **Chicago** | 242 | 10,176.00 | \$5,739.33 | \$23.72 | 8 |
| **New York** | 255 | 10,261.60 | \$5,738.29 | \$22.50 | 12 |

### 3. Charger Type Breakdown
* **DC Fast Charger:** 430 sessions | Avg Power: `24.31 kW` | Avg Duration: `2.28 hrs` | Revenue: `$10,150.09`
* **Level 1 Charger:** 459 sessions | Avg Power: `24.58 kW` | Avg Duration: `2.24 hrs` | Revenue: `$9,940.82`
* **Level 2 Charger:** 431 sessions | Avg Power: `25.11 kW` | Avg Duration: `2.28 hrs` | Revenue: `$9,676.88`

### 4. Time-of-Day Demand
* **Evening (Peak):** `362 sessions` (`27.42%`) — `$8,102.18`
* **Morning:** `336 sessions` (`25.45%`) — `$7,531.20`
* **Night:** `312 sessions` (`23.64%`) — `$6,961.33`
* **Afternoon:** `310 sessions` (`23.48%`) — `$7,173.08`

---

## 💡 Actionable Recommendations
* **Investigate Zero-kWh Billing Anomalies:** Audit the **66 flagged sessions**—prioritizing **Los Angeles (19 alerts / \$390.77)** and **San Francisco (15 alerts / \$357.69)**—to inspect charger meters and refund affected customers if hardware faults occurred.
* **Optimize Peak Capacity:** With **Evening** and **Morning** accounting for over **52.8%** of total sessions, consider dynamic time-of-use pricing or load balancing to reduce station congestion during peak commuter hours.
* **Boost Chicago Session Volume:** Chicago leads all hubs in average ticket size (**\$23.72**) despite having the lowest session count (`242`); targeted local promotions could drive high-margin revenue growth.

---

## 🛠️ Tools & Technologies Used
* **SQL (MySQL):** Data querying, `GROUP BY` aggregations, percentage share calculations, and conditional anomaly filtering.
* **Microsoft Excel:** KPI summary cards, comparative bar/column charts, and executive MIS dashboard layout.

---

## 📂 Repository Structure
```text
├── ev_charging_patterns.csv        # Raw session-level dataset (1,320 records)
├── ev_charging_mis_queries.sql     # SQL scripts answering the 5 business questions
├── EV_Charging_MIS_Report.xlsx     # Summary tables and Executive MIS Dashboard
└── README.md                       # Project documentation
