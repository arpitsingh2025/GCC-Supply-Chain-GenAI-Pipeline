# Enterprise Pipeline: Gen-AI Embedded GCC Supply Chain Intelligence Center

> **Live Production Dashboard:** [🔗 CLICK HERE TO VIEW LIVE INTERACTIVE DASHBOARD](YAHAN_APNI_POWER_BI_LIVE_LINK_PASTE_KARO)

## 🏛️ Executive Enterprise Architecture
An end-to-end data analytics and business intelligence pipeline engineered to evaluate retail supply chain metrics and net performance margins across major UAE economic zones (Dubai, Abu Dhabi, Sharjah).

### 🛠️ Technical Infrastructure
* **Core BI Engine:** Multi-tiered DAX architecture establishing corporate KPIs (Gross Revenue, Net Performance Margin).
* **Gen AI Middleware:** Custom Python script layer embedding automated text-based board briefings directly onto the layout canvas.
* **Backend Database:** Optimized transactional schema utilizing analytical Window Functions and CTEs.

### 📝 Strategic SQL View Deployment
```sql
-- Architectural CTE engineered for multi-zone supply chain analysis
WITH monthly_metrics AS (
    SELECT transaction_id, order_date, fulfillment_node AS uae_emirate, revenue_aed,
    LAG(revenue_aed, 1) OVER (PARTITION BY fulfillment_node ORDER BY order_date) AS prev_month_revenue
    FROM uae_retail_ledger
)
SELECT *, (revenue_aed - prev_month_revenue) AS revenue_variance_aed FROM monthly_metrics;
```

### 🤖 Embedded Generative AI Logic
```python
# Programmatic implementation of business intelligence reporting logic inside Power BI canvas
import matplotlib.pyplot as plt
import pandas as pd

total_rev = dataset['revenue_aed'].sum()
total_profit = dataset['net_profit_aed'].sum()
margin_per = (total_profit / total_rev) * 100 if total_rev > 0 else 0

briefing_text = (
    f"CEO EXECUTIVE BRIEFING (GCC REGION):\n\n"
    f"1. Financial Strength: Total gross invoiced revenue stands solid at AED {total_rev:,.2f}.\n"
    f"2. Margin Efficiency: Operating at a high net performance yield of {margin_per:.2f}%."
)
```
