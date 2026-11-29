-- 문제: 조건에 맞는 사용자 정보 조회하기
-- 플랫폼: 프로그래머스
-- 언어: Oracle
-- 난이도: Level 3
-- URL: https://school.programmers.co.kr/learn/courses/30/lessons/164670
내 답:
SELECT S.USER_ID,S.NICKNAME,(CITY || ' ' || STREET_ADDRESS1 || ' ' || STREET_ADDRESS2) AS 전체주소,SUBSTR(TLNO, 1, 3) || '-' ||
SUBSTR(TLNO, 4, 4) || '-' || SUBSTR(TLNO, 8, 4) AS 전화번호
FROM USED_GOODS_BOARD T,USED_GOODS_USER S
WHERE T.WRITER_ID = S.USER_ID
GROUP BY S.USER_ID, S.NICKNAME, CITY, STREET_ADDRESS1, STREET_ADDRESS2, TLNO 
HAVING COUNT(*) >= 3
ORDER BY S.USER_ID DESC;
