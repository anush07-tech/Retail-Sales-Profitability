-- Rank sub-categories by total profit within each category
SELECT
    category,
    sub_category,
    ROUND(SUM(profit), 2) AS total_profit,
    RANK() OVER (
        PARTITION BY category
        ORDER BY SUM(profit) DESC
    ) AS profit_rank_in_category
FROM orders
GROUP BY category, sub_category
ORDER BY category, profit_rank_in_category;