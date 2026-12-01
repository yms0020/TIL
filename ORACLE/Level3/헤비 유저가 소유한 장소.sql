https://school.programmers.co.kr/learn/courses/30/lessons/77487?language=oracle
내 답:
SELECT ID,NAME,HOST_ID
FROM PLACES
WHERE HOST_ID IN (SELECT HOST_ID FROM PLACES GROUP BY HOST_ID HAVING COUNT(HOST_ID) >= 2)
ORDER BY ID;
