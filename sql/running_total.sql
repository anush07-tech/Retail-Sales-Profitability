-- Yearly profit with a running total across years
SELECT
    year,
    ROUND(SUM(profit), 2) AS yearly_profit,
    ROUND(
        SUM(SUM(profit)) OVER (
            ORDER BY year
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ),
    2) AS running_total_profit
FROM orders
GROUP BY year
ORDER BY year;