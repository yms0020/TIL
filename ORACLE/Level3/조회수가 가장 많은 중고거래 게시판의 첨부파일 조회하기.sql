-- 문제: 조회수가 가장 많은 중고거래 게시판의 첨부파일 조회하기
-- 플랫폼: 프로그래머스
-- 언어: Oracle
-- 난이도: Level 3
-- URL: https://school.programmers.co.kr/learn/courses/30/lessons/164671
내 답:
SELECT CONCAT('/home/grep/src/',T.BOARD_ID,'/',S.FILE_ID,S.FILE_NAME,S.FILE_EXT) AS FILE_PATH
FROM USED_GOODS_BOARD T,USED_GOODS_FILE S
WHERE T.BOARD_ID = S.BOARD_ID 
AND T.VIEWS = (SELECT MAX(VIEWS) FROM USED_GOODS_BOARD)
ORDER BY S.FILE_ID DESC;
