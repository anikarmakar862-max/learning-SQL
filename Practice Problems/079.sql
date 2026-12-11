-- LeetCode - Medium
-- https://leetcode.com/problems/market-analysis-i/submissions/2214916333/

SELECT
    u.user_id as buyer_id,
    u.join_date::TEXT,
    COUNT(order_date) as orders_in_2019
FROM    Users u 
LEFT JOIN  Orders o  On u.user_id = o.buyer_id
    AND EXTRACT(YEAR FROM  o.order_date) =2019
GROUP BY 1,2

-- didnt need the type casting