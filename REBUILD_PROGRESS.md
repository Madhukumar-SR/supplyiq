# SupplyIQ rebuild — 29 December 2026

Implementation: `ff2b741bd3ed9a8fac36215960ba29bd623eba1f`.

## Workflow comparison
Six reference products, compared via published capability descriptions (not copied interfaces): SAP IBP — contextual exception alerts; Kinaxis Maestro — planning scenarios; Blue Yonder — network visibility; Oracle Fusion SCM — action-oriented command centers; o9 — connected demand and inventory decisions; project44 — transportation exception visibility. Sources: https://www.gocomet.com/blog/best-supply-chain-control-tower-software/ and https://www.bizz.ai/blog/kinaxis-vs-o9-vs-blue-yonder-vs-sap-ibp-vs-oracle-scm/ . SupplyIQ uses an independent, browser-only inventory exception worklist and scenario panel; it has no live enterprise network or purchase-order integration.

## Implemented
Horizontal task navigation, industrial charcoal/orange interface, separate exception, planning, supplier and SQL workspaces. Adjustable safety stock, demand and lead-time scenarios; base-versus-scenario reorder comparison, estimated cost and scenario CSV export. Existing data import/export, forecast, supplier statistics, local assistant and SQLite preserved. CSV import now limited to 5 MB.

## Checks executed
All three inline JavaScript scripts compiled. Seven logic assertions passed: 324 demo rows, CSV roundtrip, base scenario parity, higher-demand/lead-time monotonicity, procurement cost formula, three-period forecast and empty scenario. Browser UI, CDN-backed SQL runtime, accessibility and deployed commit verification still pending. Auto-deploy is enabled on existing Render static service. No paid resources added.
