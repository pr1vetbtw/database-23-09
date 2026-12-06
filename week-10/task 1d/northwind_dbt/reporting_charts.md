# Northwind – reporting vizualizácie

Spustené v pgAdmin cez Query Builder po `dbt build`.

## Graf 1 – Tržby podľa mesiacov (čiarový graf)

```sql
SELECT year, month, month_name, total_sales
FROM reporting.rpt_sales_by_month
ORDER BY year, month;
```

![Graf 1](img/graf1.png)

**Interpretácia:** _doplniť po spustení_

## Graf 2 – Tržby podľa kategórií produktov (stĺpcový graf)

```sql
SELECT category_name, total_sales
FROM reporting.rpt_sales_by_category
ORDER BY total_sales DESC;
```

![Graf 2](img/graf2.png)

**Interpretácia:** _doplniť po spustení_

## Graf 3 – Top 10 zákazníkov podľa tržieb (stĺpcový graf)

```sql
SELECT customer_name, total_sales
FROM reporting.rpt_top_customers
ORDER BY total_sales DESC
LIMIT 10;
```

![Graf 3](img/graf3.png)

**Interpretácia:** _doplniť po spustení_
