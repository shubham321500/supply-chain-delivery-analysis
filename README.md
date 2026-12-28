# Supply Chain Delivery Analysis (SQL, Power BI, Excel)

**57% of shipped orders arrive late.** This project looks at where the lateness comes from, what sales it affects and what the business could change.

![Overview dashboard](images/overview.png)

## Questions

- How often are orders late, and does it differ by shipping mode, region or time?
- How much in sales and profit is tied to late orders?
- Which products and categories matter most?
- What would happen if the delivery promise changed?

## Data

[DataCo Smart Supply Chain dataset](https://www.kaggle.com/datasets/shashwatwork/dataco-smart-supply-chain-for-big-data-analysis) from Kaggle: 180,519 order items, 65,752 orders, January 2015 to January 2018. The raw file is not included here. Customer names, emails, passwords and street addresses were not loaded into the database.

## Approach

1. **SQL (MySQL):** loaded the raw file into a staging table, built a clean table with proper data types, and answered 20 business questions.
2. **Power BI:** built a three-page dashboard (Overview, Delivery, Products).
3. **Excel:** checked the totals with a pivot table, ran an ABC analysis of products and built a delivery-promise scenario.

Net sales and shipped-order totals matched across all three tools. Unless stated otherwise, figures exclude cancelled orders.

## Findings

### Delivery

| Shipping mode | Shipped orders | Promised days | Average actual days | Late rate |
|---|---|---|---|---|
| First Class | 9,602 | 1 | 2.00 | 100.00% |
| Second Class | 12,256 | 2 | 4.00 | 79.99% |
| Same Day | 3,407 | 0 | 0.48 | 48.37% |
| Standard Class | 37,632 | 4 | 3.99 | 39.85% |

- Late rates are similar across regions (53% to 60%) and months, so shipping mode is the main difference.
- Late orders account for 18.08M of 31.64M net sales (57%).
- Profit margin is similar for late (11.83%) and not-late (12.29%) orders.

![Delivery page](images/delivery_performance.png)

### Products

- 7 of 118 products bring in about 77% of net sales (ABC class A).
- Strength Training (0.50%) and Men's Clothing (4.88%) have the lowest category margins.
- Higher discounts showed no clear link with loss-making items.

![Products page](images/products.png)

## Scenario: changing the delivery promise

| Change | Late rate |
|---|---|
| Today | 57.31% |
| First Class promises 2 days instead of 1 | 42.05% |
| Also: Second Class promises 4 days instead of 2 | 34.26% |

This assumes delivery times stay the same. It changes what customers are told, not how fast they are served.

![Scenario sheet](images/scenario.png)

## Recommendations

1. **First Class:** promise 2 days, or fix the process so that 1 day can be met.
2. **Second Class:** find out why delivery takes 4 days on average against a promise of 2.
3. **Stock:** monitor the 7 class A products most closely.
4. **Margins:** review pricing and costs in the two lowest-margin categories.

## Limitations

- Order patterns change sharply from October 2017 (one item per order and far fewer distinct products), so sales trends stop at September 2017.
- Second Class delivery times are spread almost evenly from 2 to 6 days, which suggests the data may be partly synthetic.
- The dataset does not explain why orders are late.

## Files

| File | Contents |
|---|---|
| [sql/setup.sql](sql/setup.sql) | Creates the database, loads the data and builds the clean table |
| [sql/Data Reading.sql](sql/Data%20Reading.sql) | Data checks |
| [sql/Business Questions.sql](sql/Business%20Questions.sql) | The 20 business questions |
| [Supply Chain Dashboard.pbix](Supply%20Chain%20Dashboard.pbix) | Power BI dashboard |
| [Supply Chain Analysis.xlsx](Supply%20Chain%20Analysis.xlsx) | Reconciliation, ABC analysis and scenario |
