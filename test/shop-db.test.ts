import { expect, it } from "vitest";
import { openShop, runSql } from "../src/shop-db";

it("loads the shop with its customers, orders and report period", () => {
  const db = openShop();
  expect(runSql(db, "SELECT COUNT(*) AS n FROM customers")).toEqual([{ n: 15 }]);
  expect(runSql(db, "SELECT COUNT(*) AS n FROM orders")).toEqual([{ n: 33 }]);
  expect(runSql(db, "SELECT last_month FROM report_period")).toEqual([{ last_month: "2026-06" }]);
});

it("every order belongs to a customer", () => {
  const orphans = runSql(
    openShop(),
    "SELECT COUNT(*) AS n FROM orders WHERE customer_id NOT IN (SELECT customer_id FROM customers)",
  );
  expect(orphans).toEqual([{ n: 0 }]);
});

it("says when a query file has only comments", () => {
  expect(() => runSql(openShop(), "-- todo\n/* later */", "queries/x.sql")).toThrow(
    "queries/x.sql isn't written yet",
  );
});
