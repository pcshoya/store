-- 개별 매장 매출액 조회
SELECT st.store_name,
       sa.first,
       sa.second,
       sa.third,
       sa.fourth,
       (sa.first + sa.second + sa.third + sa.fourth) total,
       TO_CHAR(TO_DATE(st.founders_day, 'YYYYMMDD'), 'YYYY"년"MM"월"DD"일"') founders_day
FROM tbl_store st, tbl_sales sa
WHERE st.store_code = sa.store_code
ORDER BY st.store_code;

-- 전체 매장 매출액 조회
SELECT SUM(first) first_sum,
       SUM(second) second_sum,
       SUM(third) third_sum,
       SUM(fourth) fourth_sum,
       SUM(first + second + third + fourth) total_sum
FROM tbl_sales;
