-- 문제: 대여 기록이 존재하는 자동차 리스트 구하기
-- 플랫폼: 프로그래머스
-- 언어: Oracle
-- 난이도: Level 3
-- URL: https://school.programmers.co.kr/learn/courses/30/lessons/157341?language=oracle
내 답:
SELECT DISTINCT T.CAR_ID
FROM CAR_RENTAL_COMPANY_CAR T,CAR_RENTAL_COMPANY_RENTAL_HISTORY S
WHERE T.CAR_ID = S.CAR_ID
AND T.CAR_TYPE = '세단'
AND S.START_DATE BETWEEN DATE '2022-10-01' AND DATE '2022-10-31'
ORDER BY T.CAR_ID DESC;

추천 답:
SELECT T.CAR_ID
FROM CAR_RENTAL_COMPANY_CAR T
WHERE T.CAR_TYPE = '세단'
AND EXISTS (
    SELECT 1
    FROM CAR_RENTAL_COMPANY_RENTAL_HISTORY S
    WHERE S.CAR_ID = T.CAR_ID
    AND EXTRACT(MONTH FROM S.START_DATE) = 10
)
ORDER BY T.CAR_ID DESC;

EXISTS를 사용하는 이유
문제에서는 대여 기록의 상세 정보가 필요한 것이 아니라, 10월에 대여를 시작한 기록이 존재하는지만 확인하면 된다.
