-- 문제: 없어진 기록 찾기
-- 플랫폼: 프로그래머스
-- 언어: Oracle
-- 난이도: Level 3
-- URL: https://school.programmers.co.kr/learn/courses/30/lessons/59042
내 답;
SELECT ANIMAL_ID,NAME
FROM ANIMAL_OUTS 
WHERE ANIMAL_ID NOT IN (SELECT ANIMAL_ID FROM ANIMAL_INS)
ORDER BY ANIMAL_ID,NAME;
