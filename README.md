# EngiTrail data challenge: A cohort retention table with CTEs

A practice challenge from the [EngiTrail](https://engitrail.com) data track. Level: **Intermediate**.
Interview type: **coding**.

## The problem

A small online shop (`data/shop.sql`) wants to know whether new customers come back. The founders
ask the classic question: of the customers who first ordered in January, how many ordered again a
month later, two months later, and so on? Last quarter's spreadsheet answered it by hand and got
it wrong in three ways: a cancelled order made someone a customer, a customer with three orders in
one month counted three times, and the newest cohorts showed 0% for months that hadn't happened
yet, which looked like everyone had left.

Write one SQL query per question, each in its own file in `queries/`, built from CTEs
(`WITH ... AS (...)`). Each query must work on **any** data in these tables, not only the rows you
can see: EngiTrail checks them against extra rows and other report periods.

### The rules

- **Counted orders:** only `completed` orders count, and only those in or before the report's last
  complete month, `report_period.last_month` (`'YYYY-MM'`; the table has one row). Cancelled orders
  and orders after that month are ignored everywhere, including when finding a first order.
- **Month of an order:** the first seven characters of `ordered_at` (`'YYYY-MM'`, UTC).
- **Cohort month:** the month of a customer's first counted order. A customer with no counted
  orders is in no cohort. A cohort exists only if it has at least one customer.
- **Cohort size:** how many customers share a cohort month.
- **Month number:** for a counted order, the number of calendar months from the cohort month to the
  order's month, as `(year * 12 + month)` of the order minus the same for the cohort. December 2025
  to January 2026 is month 1. The cohort month itself is month 0.
- **Active in month k:** the customer has at least one counted order with month number `k`. Several
  orders in the same month count once. Every customer is active in month 0.
- **Age of a cohort:** the month number of `last_month` for that cohort. A cohort **has** month `k`
  only when `k <= age`; months after that haven't finished (or started) yet.
- **Months covered:** 0 to 6. Activity in month 7 or later is ignored.
- **Retention:** `ROUND(100.0 * active_customers / cohort_size, 1)`.

| File                 | Returns these columns                                                              | Which rows, in which order                                                                                                                                                                                                                                            |
| -------------------- | ---------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `cohorts.sql`        | `cohort_month`, `customers`                                                        | One row per cohort, with its size. By `cohort_month`.                                                                                                                                                                                                                 |
| `retention.sql`      | `cohort_month`, `month_number`, `cohort_size`, `active_customers`, `retention_pct` | One row per cohort and month number `k` from 0 to 6 that the cohort **has** (`k <= age`). A month the cohort has with nobody active is **present** with `0` and `0.0`. A month the cohort is too young to have is **absent**. By `cohort_month`, then `month_number`. |
| `retention-grid.sql` | `cohort_month`, `cohort_size`, `m1`, `m2`, `m3`, `m4`, `m5`, `m6`                  | One row per cohort. `mK` is the retention for month `K`: `0.0` when the cohort has that month and nobody was active, and **`NULL`** when the cohort is too young to have it. By `cohort_month`.                                                                       |

## Constraints

- One statement per file (a `WITH ... SELECT` counts as one, `WITH RECURSIVE` too). Don't change
  the tables, the data or `src/`.
- Return exactly the columns listed, with those names, in that order.
- Never write answers into the query, such as `'2026-06'` or a list of months: the report period
  and the rows change in the checks. Read `last_month` from `report_period`.
- Name your steps as CTEs (counted orders, cohorts, activity, cohort sizes) so each rule lives in one
  place.
- Count customers, not orders: `COUNT(DISTINCT ...)` or a `DISTINCT` step.
- To get a row for months nobody was active in, start from the months that should exist (a
  `WITH RECURSIVE` counter from 0 to 6, or `VALUES`) and `LEFT JOIN` the activity to them.

## Done means

- Cohorts come from the first completed order in or before the last month; cancelled and later
  orders never place a customer in a cohort.
- A customer counts once per month, however many orders they placed.
- Month numbers are right across a year boundary, and stop at 6.
- Months a cohort has with nobody active show `0`; months it is too young to have are absent from
  `retention` and `NULL` in `retention-grid`.
- Changing `report_period.last_month` changes which months exist, with no change to the queries.
- The starter tests and the template's own tests pass, and `npm run typecheck` is clean.

## Getting started

New to this? You need [Node.js](https://nodejs.org) 22.18 or newer. Then:

```sh
npm ci
npm test            # the starter tests fail until you write the queries
npm run typecheck
```

To see what a query returns while you work on it:

```sh
npm run query -- retention
```

1. On GitHub, click **Use this template** to make your own copy of this repository.
2. In EngiTrail, open the challenge and connect your copy.
3. Plan your approach on the challenge's Plan board, then build it on the branch EngiTrail
   creates and open a pull request.

When you submit, EngiTrail runs these tests plus extra checks of the same rules on the commit you
submit. Their code isn't shown, so build to the rules above rather than to the tests.
