-- 문제: 카테고리 별 도서 판매량 집계하기
-- 플랫폼: 프로그래머스
-- 언어: Oracle
-- 난이도: Level 3
-- URL: https://school.programmers.co.kr/learn/courses/30/lessons/144855
내 답:
SELECT T.CATEGORY,SUM(S.SALES) AS TOTAL_SALES
FROM BOOK T,BOOK_SALES S
WHERE T.BOOK_ID = S.BOOK_ID
AND SALES_DATE >= DATE '2022-01-01' AND SALES_DATE < DATE '2022-02-01'
GROUP BY T.CATEGORY
ORDER BY T.CATEGORY;
