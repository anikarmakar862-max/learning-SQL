-- LeetCode - Medium
-- https://leetcode.com/problems/restaurant-growth/submissions/2214948507/
with collapsed as (
select
    visited_on,
    sum(amount) amount
from Customer
group by 1
order by visited_on)
select visited_on,
    sum(amount) over(order by visited_on
    rows between 6 preceding and current row) 
    as amount,
    round(avg(amount) over(order by visited_on
    rows between 6 preceding and current row), 2)
    as average_amount
from collapsed
offset 6
-- Late night submission - 11-12-26