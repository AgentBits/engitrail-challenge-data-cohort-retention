import { expect, it } from "vitest";
import { openShop, runQuery } from "../../../src/shop-db";

it("cohorts counts customers by the month of their first completed order", () => {
  expect(runQuery(openShop(), "cohorts")).toEqual([
    { cohort_month: "2025-12", customers: 3 },
    { cohort_month: "2026-01", customers: 3 },
    { cohort_month: "2026-02", customers: 2 },
    { cohort_month: "2026-03", customers: 1 },
    { cohort_month: "2026-05", customers: 2 },
    { cohort_month: "2026-06", customers: 1 },
  ]);
});

it("retention has a row for every month a cohort is old enough to have", () => {
  const rows = runQuery(openShop(), "retention");
  expect(rows.filter((r) => r.cohort_month === "2026-02")).toEqual([
    {
      cohort_month: "2026-02",
      month_number: 0,
      cohort_size: 2,
      active_customers: 2,
      retention_pct: 100,
    },
    {
      cohort_month: "2026-02",
      month_number: 1,
      cohort_size: 2,
      active_customers: 2,
      retention_pct: 100,
    },
    {
      cohort_month: "2026-02",
      month_number: 2,
      cohort_size: 2,
      active_customers: 0,
      retention_pct: 0,
    },
    {
      cohort_month: "2026-02",
      month_number: 3,
      cohort_size: 2,
      active_customers: 0,
      retention_pct: 0,
    },
    {
      cohort_month: "2026-02",
      month_number: 4,
      cohort_size: 2,
      active_customers: 1,
      retention_pct: 50,
    },
  ]);
  expect(rows).toHaveLength(25);
});

it("retention-grid shows NULL for months a cohort is too young to have", () => {
  expect(runQuery(openShop(), "retention-grid")).toEqual([
    {
      cohort_month: "2025-12",
      cohort_size: 3,
      m1: 66.7,
      m2: 33.3,
      m3: 33.3,
      m4: 33.3,
      m5: 0,
      m6: 33.3,
    },
    {
      cohort_month: "2026-01",
      cohort_size: 3,
      m1: 33.3,
      m2: 66.7,
      m3: 0,
      m4: 0,
      m5: 33.3,
      m6: null,
    },
    { cohort_month: "2026-02", cohort_size: 2, m1: 100, m2: 0, m3: 0, m4: 50, m5: null, m6: null },
    {
      cohort_month: "2026-03",
      cohort_size: 1,
      m1: 0,
      m2: 0,
      m3: 100,
      m4: null,
      m5: null,
      m6: null,
    },
    {
      cohort_month: "2026-05",
      cohort_size: 2,
      m1: 50,
      m2: null,
      m3: null,
      m4: null,
      m5: null,
      m6: null,
    },
    {
      cohort_month: "2026-06",
      cohort_size: 1,
      m1: null,
      m2: null,
      m3: null,
      m4: null,
      m5: null,
      m6: null,
    },
  ]);
});
