# SupplyIQ — Supply Chain Intelligence

## Live demo

[Open live demo ↗](https://supplyiq-cqc9.onrender.com)

A responsive, dependency-free analytics portfolio application by Madhukumar S R. Open `index.html` in a browser. No API keys, installation or paid server required. The built-in dataset is synthetic (18 months, 3 warehouses, 6 SKUs; 324 records).

## Features
- Warehouse, category and history filters; CSV upload and filtered export.
- Revenue, gross margin, demand, volume-weighted on-time delivery, supplier comparison.
- Latest inventory snapshots and reorder recommendations with seven-day safety stock.
- Three-period linear regression demand forecast and chronological holdout MAE.
- Local rule-based business insights assistant; not generative AI.

## CSV schema
`month,warehouse,sku,category,supplier,units,unit_price,unit_cost,stock,lead_days,orders,on_time`

One row per month/warehouse/SKU. Month is YYYY-MM; all measures are nonnegative; on_time cannot exceed orders. Stock is month-end inventory. Currency is INR. Revenue = units × price; cost = units × cost; reorder point = ceil(daily demand × (lead time + 7)); suggested quantity = max(0, reorder point − stock). Forecast treats observed months as equally spaced; use contiguous months for meaningful forecasts. The model is simple, not a production ML system. The assistant uses deterministic rules. No live feed, backend, external LLM or actual Power BI integration is included.

## Publish
Clone this repository for local development:

```sh
git clone https://github.com/Madhukumar-SR/supplyiq.git
cd supplyiq
```

Deploy via Vercel: import the repository, select Other framework preset, leave build command empty and serve the repository root as the output. Alternatively enable GitHub Pages from Settings → Pages → Deploy from a branch → main / root. No Render required. Verify the published site after deployment.

## Portfolio extension
The included `analytics.sql` contains example SQLite analytics queries over imported CSV data. Future work: real dataset, PostgreSQL ETL, more robust forecasting models, Power BI dashboard and authenticated server-side LLM integration.