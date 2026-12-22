# Analysis results

[Back to project](../README.md) · [Analysis SQL](../sql/analysis.sql)

Results derived from the supplied educational simulation. All currency figures are INR; percentage columns are expressed on a 0–100 scale. See the README validation note.

## Q1 · October 2026 performance

1,658 of 1,800 orders were delivered (92.11%). The remaining 142 did not qualify as delivered revenue.

| Total Orders | Delivered Orders | Revenue | Aov |
| --- | ---: | ---: | ---: |
| 1,800 | 1,658 | 1,897,452.05 | 1,144.42 |

## Q2 · Top 10 order cities

The three leading cities account for 44.84% of all orders; use this as a starting point for capacity planning.

| City Name | Total Orders | Pct Share |
| --- | ---: | ---: |
| Delhi | 5,022 | 16.74 |
| Bengaluru | 4,501 | 15.00 |
| Mumbai | 3,929 | 13.10 |
| Hyderabad | 2,451 | 8.17 |
| Pune | 2,105 | 7.02 |
| Chennai | 1,899 | 6.33 |
| Gurugram | 1,706 | 5.69 |
| Kolkata | 1,536 | 5.12 |
| Jaipur | 1,534 | 5.11 |
| Noida | 1,520 | 5.07 |

## Q3 · Express delivery SLA

Pune has a substantially higher breach rate than the other express cities. Investigate its local fulfillment process.

| City Name | Express Orders | Breached | Pct Late Express Orders |
| --- | ---: | ---: | ---: |
| Pune | 723 | 204 | 28.22 |
| Delhi | 1,612 | 131 | 8.13 |
| Gurugram | 559 | 45 | 8.05 |
| Mumbai | 1,255 | 100 | 7.97 |
| Chennai | 661 | 50 | 7.56 |
| Bengaluru | 1,499 | 112 | 7.47 |
| Hyderabad | 826 | 58 | 7.02 |
| Noida | 506 | 34 | 6.72 |
| Jaipur | 489 | 32 | 6.54 |
| Kolkata | 491 | 30 | 6.11 |

## Q4 · Regional Fever & Cold YoY growth

North demonstrates the strongest simulated seasonal growth. Compare inventory and staffing against the regional demand pattern.

| Region | Sales 2025 | Sales 2026 | Yoy Growth Pct |
| --- | ---: | ---: | ---: |
| North | 38,345.36 | 76,098.35 | 98.46 |
| Central | 3,231.06 | 4,731.79 | 46.45 |
| West | 26,844.25 | 38,672.99 | 44.06 |
| South | 32,253.49 | 41,890.37 | 29.88 |
| East | 5,428.97 | 6,757.36 | 24.47 |

## Q5 · Fever Panel weekly booking spikes

Four flagged city-weeks meet both the growth and booking-volume thresholds. This describes simulated demand, not disease spread or incidence.

| City Name | Yr Wk | Bookings | Prev Week | Wow Growth Pct |
| --- | ---: | ---: | ---: | ---: |
| Delhi | 202638 | 25 | 5 | 400.00 |
| Jaipur | 202639 | 17 | 3 | 466.67 |
| Jaipur | 202640 | 27 | 17 | 58.82 |
| Lucknow | 202641 | 24 | 15 | 60.00 |

## Q6 · Fever & Cold stockouts

Three Delhi and three Gurugram city-product pairs met the minimum five affected orders. Units lost are unfulfilled quantities, not realized lost revenue.

| City Name | Product Name | Orders Affected | Units Lost |
| --- | ---: | ---: | ---: |
| Delhi | Hydrolyte ORS Powder (Orange) | 23 | 39 |
| Delhi | Koflin DX Syrup | 18 | 30 |
| Delhi | Feverol 650 Tablet | 17 | 35 |
| Gurugram | Feverol 650 Tablet | 11 | 18 |
| Gurugram | Hydrolyte ORS Powder (Orange) | 7 | 12 |
| Gurugram | Koflin DX Syrup | 6 | 10 |

## Q7 · Phlebotomist ranks

Dense ranks preserve ties, including Bengaluru at rank 3. Staff names are omitted from the published output; the SQL retains the source names and IDs.

| City Name | Phlebotomist Id | Collected | Missed | Rnk |
| --- | ---: | ---: | ---: | ---: |
| Ahmedabad | 56 | 250 | 26 | 1 |
| Ahmedabad | 57 | 142 | 6 | 2 |
| Bengaluru | 19 | 229 | 16 | 1 |
| Bengaluru | 17 | 205 | 18 | 2 |
| Bengaluru | 12 | 176 | 19 | 3 |
| Bengaluru | 18 | 176 | 10 | 3 |
| Bhopal | 63 | 55 | 3 | 1 |
| Bhopal | 62 | 43 | 2 | 2 |
| Chandigarh | 60 | 120 | 8 | 1 |
| Chandigarh | 61 | 78 | 7 | 2 |
| Chennai | 43 | 211 | 12 | 1 |
| Chennai | 41 | 162 | 11 | 2 |
| Chennai | 42 | 146 | 7 | 3 |
| Delhi | 10 | 248 | 22 | 1 |
| Delhi | 2 | 239 | 23 | 2 |
| Delhi | 8 | 239 | 16 | 2 |
| Delhi | 7 | 234 | 20 | 3 |
| Gurugram | 37 | 233 | 11 | 1 |
| Gurugram | 40 | 129 | 12 | 2 |
| Gurugram | 39 | 127 | 10 | 3 |
| Hyderabad | 31 | 204 | 11 | 1 |
| Hyderabad | 29 | 156 | 18 | 2 |
| Hyderabad | 28 | 152 | 6 | 3 |
| Indore | 58 | 146 | 7 | 1 |
| Indore | 59 | 75 | 5 | 2 |
| Jaipur | 53 | 264 | 17 | 1 |
| Jaipur | 52 | 174 | 11 | 2 |
| Jaipur | 51 | 160 | 12 | 3 |
| Kolkata | 50 | 196 | 11 | 1 |
| Kolkata | 48 | 140 | 11 | 2 |
| Kolkata | 49 | 132 | 10 | 3 |
| Lucknow | 55 | 256 | 14 | 1 |
| Lucknow | 54 | 217 | 10 | 2 |
| Mumbai | 22 | 189 | 13 | 1 |
| Mumbai | 26 | 185 | 12 | 2 |
| Mumbai | 20 | 173 | 14 | 3 |
| Noida | 45 | 206 | 17 | 1 |
| Noida | 46 | 178 | 17 | 2 |
| Noida | 47 | 135 | 15 | 3 |
| Pune | 33 | 192 | 16 | 1 |
| Pune | 35 | 188 | 8 | 2 |
| Pune | 34 | 172 | 9 | 3 |

## Q8 · Generic switching and savings

Diabetes has the largest estimated absolute savings. The switching percentage uses all fulfilled order lines, not only eligible items.

| Category | Total Items | Switched Items | Switched Pct | Customer Savings |
| --- | ---: | ---: | ---: | ---: |
| Diabetes | 8,575 | 1,519 | 17.71 | 275,291.91 |
| Digestive | 6,204 | 1,138 | 18.34 | 136,323.14 |
| Cardiac | 7,618 | 1,419 | 18.63 | 134,352.50 |
| Pain Relief | 6,303 | 1,128 | 17.90 | 133,133.65 |
| Fever & Cold | 9,343 | 1,389 | 14.87 | 98,808.10 |
| Devices | 2,536 | 0 | 0.00 | 0.00 |
| Personal Care | 6,956 | 0 | 0.00 | 0.00 |
| Skin Care | 6,303 | 0 | 0.00 | 0.00 |
| Vitamins & Supplements | 10,025 | 0 | 0.00 | 0.00 |

Overall: **6,593** qualifying switches across **63,863** fulfilled lines (**10.32%**), with estimated savings of **₹777,909.30**.
