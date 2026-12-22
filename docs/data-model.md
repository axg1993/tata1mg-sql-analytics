# Data model and metric definitions

[Back to project](../README.md) · [Analysis SQL](../sql/analysis.sql)

## Table inventory

| Table | Grain | Primary key | Foreign keys |
|---|---|---|---|
| cities | One city | city_id | — |
| customers | One customer | customer_id | city_id → cities |
| products | One product | product_id | — |
| orders | One order | order_id | customer_id → customers |
| order_items | One order line | order_item_id | order_id → orders; product_id → products; substituted_from_product_id → products (nullable) |
| lab_tests | One test | test_id | — |
| phlebotomists | One staff member | phlebotomist_id | city_id → cities |
| lab_bookings | One booking | booking_id | customer_id → customers; test_id → lab_tests; phlebotomist_id → phlebotomists |
| consultations | One consultation (not analyzed) | consult_id | customer_id → customers |

Orders inherit the customer's city. Lab bookings inherit the phlebotomist's city. The two keys in order_items pointing to products distinguish purchased and originally requested products.

## KPI definitions

| Metric | Calculation / scope |
|---|---|
| Total orders | All orders in the selected period |
| Delivered orders | Orders where order_status = 'Delivered' |
| Revenue | Sum of delivered order_value |
| AOV | Average order_value among delivered orders |
| City share | City order count divided by all order records × 100 |
| Express breach rate | Express city orders with a delivery timestamp and more than 60 elapsed whole minutes / express city orders with a delivery timestamp × 100 |
| Seasonal sales | Sum of quantity × unit_price on fulfilled lines of delivered orders for the Fever & Cold category |
| YoY growth | (2026 sales − 2025 sales) / 2025 sales × 100; NULL for a zero baseline |
| WoW booking growth | (current bookings − prior bookings) / prior bookings × 100; consecutive ISO weeks, ≥15 current bookings, >50% growth |
| Orders affected | Distinct order IDs with a qualifying out-of-stock line, by city/product |
| Units lost | Sum of unfulfilled line quantities; not a monetary lost-revenue estimate |
| Collection rank | Dense rank of completed collection counts within each city |
| Switching rate | Fulfilled order lines with a branded original, generic purchase and lower actual unit price / all fulfilled lines × 100 |
| Estimated savings | Sum of (original catalog selling price − actual purchased unit price) × quantity for qualifying switches |

## Interpretation boundaries

- Half-open timestamp filters include the entirety of the last calendar day.
- Weekly booking counts include all collection statuses, consistent with the booking-volume question. The first observed week is a partial week if the date filter starts midweek; weeks with no prior consecutive positive count have no percentage baseline.
- City and category shares count records/lines, not individual customers or quantities.
- The substitution denominator includes every fulfilled line in its category, not just eligible branded lines. Savings use catalog prices as the original counterfactual and do not account for historical promotions.
- Staff rankings include members with booking records and allow ties; missed collections are context, not the ranking metric.
- The simulated dataset cannot support claims about Tata 1mg's real operations or medical recommendations.
