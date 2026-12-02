
# Oracle SQL 조건 처리 (Conditional Expression)

## 1. 조건 처리란?

=> 특정 조건을 확인하고 조건의 결과에 따라 서로 다른 값을 반환하는 것을 의미한다.

프로그래밍에서 사용하는 if, else if, else와 비슷한 역할을 한다.

Oracle SQL에서는 대표적으로 DECODE() 함수와 CASE 표현식을 사용한다.

| 구분 | 설명 |
|---|---|
| DECODE() | 특정 값과 비교값이 일치하는지 확인하여 결과 반환 |
| CASE | 값의 일치 여부 또는 다양한 조건에 따라 결과 반환 |

- DECODE()는 Oracle 고유 함수이다.
- CASE는 SQL 표준 표현식이다.
- CASE는 일반적으로 CASE문이라고 부르지만, SQL에서는 조건에 따라 값을 반환하는 표현식이다.
- 두 문법 모두 SELECT, WHERE, ORDER BY 등에서 사용할 수 있다.

---

## 2. 예시 데이터

이후 예제에서는 다음과 같은 EMPLOYEE 테이블을 사용한다.

| EMPLOYEE_ID | NAME | DEPT_CODE | SALARY | BONUS |
|---:|---|---|---:|---:|
| 1 | KIM | A | 3000000 | 500000 |
| 2 | LEE | B | 2500000 | NULL |
| 3 | PARK | A | 4000000 | 1000000 |
| 4 | CHOI | C | 5000000 | NULL |
| 5 | HAN | D | 2000000 | 200000 |

---

## 3. DECODE() 함수

=> 특정 값과 비교값을 순서대로 비교하여 일치하는 경우 지정한 결과를 반환하는 함수이다.

### 기본 문법

```sql
DECODE(
    대상 데이터,
    비교값1, 반환값1,
    비교값2, 반환값2,
    비교값3, 반환값3,
    기본값
)
```

### 구성 요소

| 구성 요소 | 설명 |
|---|---|
| 대상 데이터 | 비교할 컬럼 또는 표현식 |
| 비교값 | 대상 데이터와 비교할 값 |
| 반환값 | 비교값이 일치할 경우 반환할 값 |
| 기본값 | 모든 비교값이 일치하지 않을 경우 반환할 값 |

기본값은 생략할 수 있으며, 생략한 경우 일치하는 값이 없으면 NULL을 반환한다.

### 실행 원리

```text
DECODE(A, B, C, D, E, F)
            ↓
        A = B ?
        ├─ YES → C 반환
        └─ NO
             ↓
         A = D ?
         ├─ YES → E 반환
         └─ NO  → F 반환
```

왼쪽부터 순서대로 비교하며 처음으로 일치하는 비교값의 반환값을 사용한다.

---

## 4. DECODE() 기본 사용 방법

### 4-1. 값이 일치하는 경우

```sql
SELECT DECODE('A', 'A', '일치', '불일치')
FROM DUAL;
```

### 실행 결과

```text
일치
```

### 4-2. 값이 일치하지 않는 경우

```sql
SELECT DECODE('B', 'A', '일치', '불일치')
FROM DUAL;
```

### 실행 결과

```text
불일치
```

### 4-3. 여러 개의 값 비교

```sql
SELECT DECODE(
           'B',
           'A', '개발팀',
           'B', '인사팀',
           'C', '영업팀',
           '기타'
       ) AS DEPT_NAME
FROM DUAL;
```

### 실행 과정

```text
대상 데이터 : B

B = A → 불일치
B = B → 일치
        ↓
      인사팀 반환
```

### 실행 결과

```text
인사팀
```

### 4-4. 기본값을 생략하는 경우

```sql
SELECT DECODE(
           'D',
           'A', '개발팀',
           'B', '인사팀',
           'C', '영업팀'
       )
FROM DUAL;
```

### 실행 결과

```text
NULL
```

일치하는 비교값이 없고 기본값도 존재하지 않으므로 NULL을 반환한다.

---

## 5. DECODE() 실무 사용 방법

### 5-1. 부서 코드에 따른 부서명 반환

```sql
SELECT EMPLOYEE_ID,
       NAME,
       DEPT_CODE,
       DECODE(
           DEPT_CODE,
           'A', '개발팀',
           'B', '인사팀',
           'C', '영업팀',
           '기타'
       ) AS DEPT_NAME
FROM EMPLOYEE;
```

### 실행 결과

| EMPLOYEE_ID | NAME | DEPT_CODE | DEPT_NAME |
|---:|---|---|---|
| 1 | KIM | A | 개발팀 |
| 2 | LEE | B | 인사팀 |
| 3 | PARK | A | 개발팀 |
| 4 | CHOI | C | 영업팀 |
| 5 | HAN | D | 기타 |

DB에는 부서 코드가 저장되어 있지만 조회 결과에서는 사용자가 이해하기 쉬운 부서명으로 반환할 수 있다.

### 5-2. 상태 코드 변환

```sql
SELECT ORDER_ID,
       DECODE(
           STATUS,
           'W', '대기',
           'P', '진행 중',
           'C', '완료',
           'F', '실패',
           '알 수 없음'
       ) AS STATUS_NAME
FROM ORDERS;
```

### 5-3. 조건에 따른 숫자 계산

```sql
SELECT NAME,
       SALARY,
       DECODE(
           DEPT_CODE,
           'A', SALARY * 1.1,
           'B', SALARY * 1.2,
           SALARY
       ) AS NEW_SALARY
FROM EMPLOYEE;
```

### 실행 결과

| NAME | SALARY | NEW_SALARY |
|---|---:|---:|
| KIM | 3000000 | 3300000 |
| LEE | 2500000 | 3000000 |
| PARK | 4000000 | 4400000 |
| CHOI | 5000000 | 5000000 |
| HAN | 2000000 | 2000000 |

- A 부서 : 급여 10% 인상
- B 부서 : 급여 20% 인상
- 나머지 부서 : 기존 급여 반환

SELECT절에서 계산한 결과이므로 실제 급여 데이터가 변경되는 것은 아니다.

---

## 6. DECODE()와 NULL 비교

일반적인 SQL 비교 연산에서는 NULL과 NULL을 비교하면 UNKNOWN이 발생한다.

하지만 DECODE()는 두 NULL을 동일한 값으로 취급한다.

### EX :

```sql
SELECT DECODE(NULL, NULL, '일치', '불일치')
FROM DUAL;
```

### 실행 결과

```text
일치
```

### NULL 처리

```sql
SELECT NAME,
       BONUS,
       DECODE(BONUS, NULL, 0, BONUS) AS NEW_BONUS
FROM EMPLOYEE;
```

### 실행 결과

| NAME | BONUS | NEW_BONUS |
|---|---:|---:|
| KIM | 500000 | 500000 |
| LEE | NULL | 0 |
| PARK | 1000000 | 1000000 |
| CHOI | NULL | 0 |
| HAN | 200000 | 200000 |

### 동일한 목적의 NVL()

```sql
SELECT NAME,
       NVL(BONUS, 0) AS NEW_BONUS
FROM EMPLOYEE;
```

단순한 NULL 값 대체가 목적이라면 NVL() 또는 COALESCE()를 사용하는 것이 이해하기 쉽다.

---

## 7. DECODE() 사용 시 주의 사항

### 7-1. 기본적으로 값의 일치 여부를 비교한다.

DECODE()는 대상 데이터와 비교값의 동등 비교를 수행한다.

다음과 같은 범위 비교 조건을 직접 비교값으로 사용할 수 없다.

- >
- <
- >=
- <=
- BETWEEN
- LIKE
- AND
- OR

이러한 조건을 처리할 때는 CASE 표현식을 사용하는 것이 좋다.

### 7-2. 자료형에 주의해야 한다.

DECODE()는 비교값과 반환값의 자료형에 따라 암시적 형변환을 수행할 수 있다.

일반적으로 첫 번째 비교값의 자료형은 비교 과정에 영향을 주고, 첫 번째 반환값의 자료형은 최종 반환 자료형에 영향을 준다.

숫자 자료형에는 별도의 숫자 우선순위 규칙도 적용된다.

### 잘못된 사용 예시

```sql
SELECT DECODE(
           DEPT_CODE,
           'A', 100,
           'B', '인사팀',
           0
       )
FROM EMPLOYEE;
```

첫 번째 반환값이 숫자이므로 '인사팀'을 숫자로 변환하는 과정에서 오류가 발생할 수 있다.

### 올바른 사용 예시

```sql
SELECT DECODE(
           DEPT_CODE,
           'A', '100',
           'B', '인사팀',
           '0'
       )
FROM EMPLOYEE;
```

비교값과 반환값의 자료형은 각각 동일하거나 호환되도록 작성하는 것이 좋다.

### 7-3. 매개변수 개수 제한

DECODE()는 대상 데이터, 비교값, 반환값, 기본값을 모두 포함하여 최대 255개의 구성 요소를 사용할 수 있다.

---

## 8. CASE 표현식

=> 조건을 순서대로 확인하여 조건이 참(TRUE)인 경우 지정한 값을 반환하는 SQL 표현식이다.

프로그래밍의 if, else if, else와 비슷한 역할을 한다.

CASE는 SQL 표준 문법으로 Oracle뿐만 아니라 MySQL, PostgreSQL, SQL Server 등에서도 사용할 수 있다.

### CASE의 종류

| 종류 | 영문명 | 설명 |
|---|---|---|
| 단순 CASE | Simple CASE | 대상 값과 비교값의 일치 여부 확인 |
| 검색 CASE | Searched CASE | 다양한 조건식의 참, 거짓 여부 확인 |

---

## 9. 단순 CASE (Simple CASE)

=> 하나의 대상 데이터와 여러 비교값을 순서대로 비교하는 방식이다.

DECODE()와 유사한 역할을 한다.

### 기본 문법

```sql
CASE 대상 데이터
    WHEN 비교값1 THEN 반환값1
    WHEN 비교값2 THEN 반환값2
    WHEN 비교값3 THEN 반환값3
    ELSE 기본값
END
```

### 구성 요소

| 문법 | 설명 |
|---|---|
| CASE | 조건 표현식 시작 |
| 대상 데이터 | 비교할 컬럼 또는 표현식 |
| WHEN | 대상 데이터와 비교할 값 |
| THEN | 비교값이 일치할 경우 반환할 값 |
| ELSE | 모든 비교값이 일치하지 않을 경우 반환할 값 |
| END | 조건 표현식 종료 |

### EX :

```sql
SELECT NAME,
       DEPT_CODE,
       CASE DEPT_CODE
           WHEN 'A' THEN '개발팀'
           WHEN 'B' THEN '인사팀'
           WHEN 'C' THEN '영업팀'
           ELSE '기타'
       END AS DEPT_NAME
FROM EMPLOYEE;
```

### 실행 결과

| NAME | DEPT_CODE | DEPT_NAME |
|---|---|---|
| KIM | A | 개발팀 |
| LEE | B | 인사팀 |
| PARK | A | 개발팀 |
| CHOI | C | 영업팀 |
| HAN | D | 기타 |

### DECODE()와 비교

```sql
DECODE(
    DEPT_CODE,
    'A', '개발팀',
    'B', '인사팀',
    'C', '영업팀',
    '기타'
)
```

```sql
CASE DEPT_CODE
    WHEN 'A' THEN '개발팀'
    WHEN 'B' THEN '인사팀'
    WHEN 'C' THEN '영업팀'
    ELSE '기타'
END
```

위 두 표현식은 예시 데이터에 대해 동일한 결과를 반환한다.

---

## 10. 검색 CASE (Searched CASE)

=> WHEN 뒤에 조건식을 작성하고 조건이 TRUE인 경우 지정한 값을 반환하는 방식이다.

단순 CASE와 다르게 다양한 비교 연산자와 논리 연산자를 사용할 수 있다.

### 기본 문법

```sql
CASE
    WHEN 조건식1 THEN 반환값1
    WHEN 조건식2 THEN 반환값2
    WHEN 조건식3 THEN 반환값3
    ELSE 기본값
END
```

### 구성 요소

| 문법 | 설명 |
|---|---|
| CASE | 조건 표현식 시작 |
| WHEN | 참, 거짓을 판단할 조건식 |
| THEN | 조건식이 TRUE일 경우 반환할 값 |
| ELSE | 모든 조건이 TRUE가 아닐 경우 반환할 값 |
| END | 조건 표현식 종료 |

### 실행 원리

```text
CASE
  ↓
조건식1 확인
  ├─ TRUE → 반환값1 반환
  └─ FALSE 또는 UNKNOWN
          ↓
     조건식2 확인
          ├─ TRUE → 반환값2 반환
          └─ FALSE 또는 UNKNOWN
                  ↓
             조건식3 확인
                  ├─ TRUE → 반환값3 반환
                  └─ FALSE 또는 UNKNOWN
                          ↓
                       ELSE 반환
```

### EX : 급여에 따른 등급 분류

```sql
SELECT NAME,
       SALARY,
       CASE
           WHEN SALARY >= 4000000 THEN 'A'
           WHEN SALARY >= 3000000 THEN 'B'
           WHEN SALARY >= 2000000 THEN 'C'
           ELSE 'D'
       END AS SALARY_GRADE
FROM EMPLOYEE;
```

### 실행 결과

| NAME | SALARY | SALARY_GRADE |
|---|---:|---|
| KIM | 3000000 | B |
| LEE | 2500000 | C |
| PARK | 4000000 | A |
| CHOI | 5000000 | A |
| HAN | 2000000 | C |

---

## 11. 단순 CASE와 검색 CASE의 차이

### 단순 CASE

```sql
CASE STATUS
    WHEN 'W' THEN '대기'
    WHEN 'P' THEN '진행 중'
    WHEN 'C' THEN '완료'
    ELSE '기타'
END
```

### 검색 CASE

```sql
CASE
    WHEN STATUS = 'W' THEN '대기'
    WHEN STATUS = 'P' THEN '진행 중'
    WHEN STATUS = 'C' THEN '완료'
    ELSE '기타'
END
```

### 비교

| 구분 | 단순 CASE | 검색 CASE |
|---|---|---|
| CASE 뒤 대상 데이터 | 필요 | 없음 |
| WHEN 뒤 작성 내용 | 비교값 | 조건식 |
| 값의 일치 여부 | 가능 | 가능 |
| 크기 비교 | 불가능 | 가능 |
| 범위 비교 | 불가능 | 가능 |
| AND, OR | 조건으로 직접 사용 불가 | 가능 |
| IS NULL | 조건으로 직접 사용 불가 | 가능 |
| 여러 컬럼 조건 비교 | 제한적 | 가능 |
| DECODE()와 유사성 | 높음 | 낮음 |

복잡한 조건을 처리할 때는 검색 CASE를 사용하는 것이 좋다.

---

## 12. CASE에서 사용할 수 있는 조건

검색 CASE에서는 다양한 SQL 조건을 사용할 수 있다.

| 조건 | 설명 |
|---|---|
| = | 두 값이 같음 |
| <> | 두 값이 다름 |
| != | 두 값이 다름 |
| > | 초과 |
| < | 미만 |
| >= | 이상 |
| <= | 이하 |
| BETWEEN | 특정 범위에 포함 |
| IN | 여러 값 중 하나와 일치 |
| LIKE | 특정 문자열 패턴과 일치 |
| IS NULL | NULL인지 확인 |
| IS NOT NULL | NULL이 아닌지 확인 |
| AND | 모든 조건이 TRUE인지 확인 |
| OR | 하나 이상의 조건이 TRUE인지 확인 |
| NOT | 조건의 논리적 부정 |
| EXISTS | 서브쿼리 결과가 존재하는지 확인 |

---

## 13. CASE와 조건 순서

CASE는 위에서부터 순서대로 조건을 확인하며 처음으로 TRUE인 조건의 반환값을 사용한다.

따라서 조건을 작성하는 순서가 중요하다.

### 잘못된 사용 방법

```sql
SELECT NAME,
       SALARY,
       CASE
           WHEN SALARY >= 2000000 THEN 'C'
           WHEN SALARY >= 3000000 THEN 'B'
           WHEN SALARY >= 4000000 THEN 'A'
           ELSE 'D'
       END AS GRADE
FROM EMPLOYEE;
```

SALARY가 5000000인 경우에도 첫 번째 조건을 만족하기 때문에 C를 반환한다.

### 실행 과정

```text
SALARY = 5000000
        ↓
SALARY >= 2000000
        ↓
TRUE
        ↓
'C' 반환
        ↓
이후 조건은 확인하지 않음
```

### 올바른 사용 방법

```sql
SELECT NAME,
       SALARY,
       CASE
           WHEN SALARY >= 4000000 THEN 'A'
           WHEN SALARY >= 3000000 THEN 'B'
           WHEN SALARY >= 2000000 THEN 'C'
           ELSE 'D'
       END AS GRADE
FROM EMPLOYEE;
```

### 실행 과정

```text
SALARY = 5000000
        ↓
SALARY >= 4000000
        ↓
TRUE
        ↓
'A' 반환
```

### 핵심

- CASE는 처음으로 TRUE인 조건의 결과를 반환한다.
- 이상(>=) 조건은 일반적으로 큰 값부터 비교한다.
- 이하(<=) 조건은 일반적으로 작은 값부터 비교한다.
- 조건이 서로 겹치는 경우 조건의 순서에 주의해야 한다.

---

## 14. CASE와 BETWEEN

=> 특정 범위에 포함되는 데이터를 분류할 때 사용한다.

### EX :

```sql
SELECT NAME,
       SALARY,
       CASE
           WHEN SALARY BETWEEN 2000000 AND 2999999
               THEN 'C'
           WHEN SALARY BETWEEN 3000000 AND 3999999
               THEN 'B'
           WHEN SALARY >= 4000000
               THEN 'A'
           ELSE 'D'
       END AS GRADE
FROM EMPLOYEE;
```

위 예제는 급여가 정수 단위로 저장된다는 가정이다.

### BETWEEN의 특징

```sql
SALARY BETWEEN 2000000 AND 2999999
```

다음 조건과 동일하다.

```sql
SALARY >= 2000000
AND SALARY <= 2999999
```

BETWEEN은 시작값과 종료값을 모두 포함한다.

소수점이 존재하는 데이터라면 다음과 같이 작성하여 범위 사이에 누락되는 값이 없도록 할 수 있다.

```sql
CASE
    WHEN SALARY >= 4000000 THEN 'A'
    WHEN SALARY >= 3000000 THEN 'B'
    WHEN SALARY >= 2000000 THEN 'C'
    ELSE 'D'
END
```

---

## 15. CASE와 IN

=> 여러 값 중 하나와 일치하는 데이터를 동일한 그룹으로 분류할 때 사용한다.

### EX :

```sql
SELECT NAME,
       DEPT_CODE,
       CASE
           WHEN DEPT_CODE IN ('A', 'B') THEN '관리 부문'
           WHEN DEPT_CODE IN ('C', 'D') THEN '사업 부문'
           ELSE '기타'
       END AS DEPT_GROUP
FROM EMPLOYEE;
```

### 실행 결과

| NAME | DEPT_CODE | DEPT_GROUP |
|---|---|---|
| KIM | A | 관리 부문 |
| LEE | B | 관리 부문 |
| PARK | A | 관리 부문 |
| CHOI | C | 사업 부문 |
| HAN | D | 사업 부문 |

### 동일한 목적의 OR 조건

```sql
CASE
    WHEN DEPT_CODE = 'A'
      OR DEPT_CODE = 'B' THEN '관리 부문'
    ELSE '기타'
END
```

비교 대상이 여러 개라면 IN을 사용하여 간결하게 표현할 수 있다.

---

## 16. CASE와 LIKE

=> 특정 문자열 패턴에 따라 데이터를 분류할 때 사용한다.

### EX :

```sql
SELECT PRODUCT_CODE,
       CASE
           WHEN PRODUCT_CODE LIKE 'A%' THEN 'A 상품군'
           WHEN PRODUCT_CODE LIKE 'B%' THEN 'B 상품군'
           ELSE '기타 상품군'
       END AS CATEGORY
FROM PRODUCT;
```

### 실행 결과 예시

| PRODUCT_CODE | CATEGORY |
|---|---|
| A001 | A 상품군 |
| A002 | A 상품군 |
| B001 | B 상품군 |
| C001 | 기타 상품군 |

### SUBSTR()를 사용한 방법

```sql
SELECT PRODUCT_CODE,
       CASE SUBSTR(PRODUCT_CODE, 1, 1)
           WHEN 'A' THEN 'A 상품군'
           WHEN 'B' THEN 'B 상품군'
           ELSE '기타 상품군'
       END AS CATEGORY
FROM PRODUCT;
```

### INSTR()를 사용한 방법

```sql
SELECT PRODUCT_CODE,
       CASE
           WHEN INSTR(PRODUCT_CODE, 'A') = 1 THEN 'A 상품군'
           WHEN INSTR(PRODUCT_CODE, 'B') = 1 THEN 'B 상품군'
           ELSE '기타 상품군'
       END AS CATEGORY
FROM PRODUCT;
```

위 세 가지 방법은 예시와 같이 문자열의 첫 번째 문자를 기준으로 분류하는 경우 동일한 목적을 수행한다.

---

## 17. CASE와 AND, OR

### 17-1. AND 사용

=> 여러 조건을 모두 만족하는 경우 결과를 반환한다.

```sql
SELECT NAME,
       DEPT_CODE,
       SALARY,
       CASE
           WHEN DEPT_CODE = 'A'
            AND SALARY >= 3000000 THEN '대상'
           ELSE '비대상'
       END AS RESULT
FROM EMPLOYEE;
```

### 실행 결과

| NAME | DEPT_CODE | SALARY | RESULT |
|---|---|---:|---|
| KIM | A | 3000000 | 대상 |
| LEE | B | 2500000 | 비대상 |
| PARK | A | 4000000 | 대상 |
| CHOI | C | 5000000 | 비대상 |
| HAN | D | 2000000 | 비대상 |

### 17-2. OR 사용

=> 여러 조건 중 하나 이상을 만족하는 경우 결과를 반환한다.

```sql
SELECT NAME,
       CASE
           WHEN DEPT_CODE = 'A'
             OR SALARY >= 4000000 THEN '대상'
           ELSE '비대상'
       END AS RESULT
FROM EMPLOYEE;
```

### 17-3. AND와 OR 중첩

```sql
SELECT NAME,
       CASE
           WHEN (DEPT_CODE = 'A' OR DEPT_CODE = 'B')
            AND SALARY >= 3000000 THEN '대상'
           ELSE '비대상'
       END AS RESULT
FROM EMPLOYEE;
```

AND는 OR보다 우선순위가 높다.

복합 조건을 사용할 때는 괄호를 사용하여 조건의 범위를 명확하게 표현하는 것이 좋다.

---

## 18. CASE와 NULL 처리

### 18-1. NULL 여부 확인

```sql
SELECT NAME,
       BONUS,
       CASE
           WHEN BONUS IS NULL THEN '미등록'
           ELSE '등록'
       END AS BONUS_STATUS
FROM EMPLOYEE;
```

### 실행 결과

| NAME | BONUS | BONUS_STATUS |
|---|---:|---|
| KIM | 500000 | 등록 |
| LEE | NULL | 미등록 |
| PARK | 1000000 | 등록 |
| CHOI | NULL | 미등록 |
| HAN | 200000 | 등록 |

### 18-2. NULL을 0으로 대체

```sql
SELECT NAME,
       CASE
           WHEN BONUS IS NULL THEN 0
           ELSE BONUS
       END AS BONUS
FROM EMPLOYEE;
```

### 동일한 목적의 NVL()

```sql
SELECT NAME,
       NVL(BONUS, 0) AS BONUS
FROM EMPLOYEE;
```

### 18-3. 잘못된 NULL 비교

```sql
CASE BONUS
    WHEN NULL THEN '미등록'
    ELSE '등록'
END
```

단순 CASE는 일반적인 동등 비교를 수행하므로 NULL과 NULL이 일치하지 않는다.

### 올바른 NULL 비교

```sql
CASE
    WHEN BONUS IS NULL THEN '미등록'
    ELSE '등록'
END
```

### DECODE()와 CASE의 NULL 비교 차이

| 문법 | 반환값 |
|---|---|
| `DECODE(NULL, NULL, 'Y', 'N')` | Y |
| `CASE NULL WHEN NULL THEN 'Y' ELSE 'N' END` | N |
| `CASE WHEN NULL IS NULL THEN 'Y' ELSE 'N' END` | Y |

CASE에서 NULL을 확인할 때는 검색 CASE와 IS NULL을 사용해야 한다.

---

## 19. CASE에서 ELSE를 생략하는 경우

ELSE는 필수 문법이 아니다.

모든 조건이 TRUE가 아니고 ELSE가 생략된 경우 NULL을 반환한다.

### EX :

```sql
SELECT NAME,
       CASE
           WHEN DEPT_CODE = 'A' THEN '개발팀'
       END AS DEPT_NAME
FROM EMPLOYEE;
```

### 실행 결과

| NAME | DEPT_NAME |
|---|---|
| KIM | 개발팀 |
| LEE | NULL |
| PARK | 개발팀 |
| CHOI | NULL |
| HAN | NULL |

### ELSE NULL과 동일한 목적

```sql
CASE
    WHEN DEPT_CODE = 'A' THEN '개발팀'
    ELSE NULL
END
```

이러한 특징은 COUNT(), SUM() 등의 집계 함수와 함께 사용할 때 유용하다.

---

## 20. CASE의 단락 평가 (Short-Circuit Evaluation)

=> 필요한 결과를 찾으면 이후 조건을 평가하지 않는 방식이다.

CASE는 조건을 왼쪽 또는 위에서부터 순서대로 확인한다.

### EX :

```sql
SELECT CASE
           WHEN 1 = 1 THEN 100
           WHEN 1 / 0 = 1 THEN 200
           ELSE 0
       END
FROM DUAL;
```

### 실행 결과

```text
100
```

첫 번째 조건이 TRUE이므로 이후 조건인 1 / 0 = 1은 평가하지 않는다.

### 실무 사용 예시 : 0으로 나누는 오류 방지

```sql
SELECT PRODUCT_CODE,
       CASE
           WHEN QUANTITY = 0 THEN NULL
           ELSE TOTAL_PRICE / QUANTITY
       END AS UNIT_PRICE
FROM PRODUCT;
```

QUANTITY가 0이면 NULL을 반환하고 나눗셈을 수행하지 않는다.

### 동일한 목적의 NULLIF()

```sql
SELECT PRODUCT_CODE,
       TOTAL_PRICE / NULLIF(QUANTITY, 0) AS UNIT_PRICE
FROM PRODUCT;
```

단, CASE의 단락 평가가 자료형 불일치나 SQL 문법 오류까지 방지하는 것은 아니다.

---

## 21. CASE와 날짜 연산

날짜 데이터의 차이를 계산하고 그 결과에 따라 데이터를 분류할 수 있다.

### 21-1. 대여 기간 분류

START_DATE와 END_DATE가 DATE 자료형이고 시작일과 종료일을 모두 대여 일수에 포함한다고 가정한다.

```sql
SELECT HISTORY_ID,
       START_DATE,
       END_DATE,
       CASE
           WHEN TRUNC(END_DATE) - TRUNC(START_DATE) + 1 >= 30
               THEN '장기 대여'
           ELSE '단기 대여'
       END AS RENT_TYPE
FROM RENTAL_HISTORY;
```

### 실행 결과 예시

| START_DATE | END_DATE | 대여 일수 | RENT_TYPE |
|---|---|---:|---|
| 2026-01-01 | 2026-01-10 | 10 | 단기 대여 |
| 2026-01-01 | 2026-01-30 | 30 | 장기 대여 |
| 2026-01-01 | 2026-02-10 | 41 | 장기 대여 |

### +1을 사용하는 이유

시작일과 종료일을 모두 포함하기 위해 사용한다.

```text
종료일 - 시작일

2026-01-10 - 2026-01-01 = 9일

시작일과 종료일을 모두 포함

9 + 1 = 10일
```

TRUNC()는 날짜의 시간 부분을 제거한다.

실제 경과 시간을 계산하는 경우에는 +1 또는 TRUNC()가 필요하지 않을 수 있다.

### 21-2. 날짜에 따른 상태 분류

```sql
SELECT JOB_ID,
       END_DATE,
       CASE
           WHEN END_DATE IS NULL THEN '종료일 미등록'
           WHEN END_DATE < SYSDATE THEN '기한 만료'
           ELSE '기한 내'
       END AS STATUS
FROM JOB;
```

### 21-3. 현재 날짜 기준 대여 상태 확인

START_DATE와 END_DATE가 대여 시작 및 종료 날짜이며 종료일 전체를 대여 기간에 포함한다고 가정한다.

```sql
SELECT CAR_ID,
       CASE
           WHEN SYSDATE >= TRUNC(START_DATE)
            AND SYSDATE < TRUNC(END_DATE) + 1
               THEN '대여 중'
           ELSE '대여 가능'
       END AS RENT_STATUS
FROM RENTAL_HISTORY;
```

위 SQL은 개별 대여 이력을 기준으로 상태를 반환한다.

하나의 차량에 여러 대여 이력이 존재하는 경우에는 차량별 집계 또는 EXISTS 등의 추가 처리가 필요하다.

---

## 22. CASE와 SUM() 집계 함수

=> 조건을 만족하는 데이터만 합산하거나 조건별 데이터 개수를 계산할 때 사용한다.

이러한 방식을 조건부 집계(Conditional Aggregation)라고 한다.

### 22-1. 특정 부서의 급여 합계

```sql
SELECT SUM(
           CASE
               WHEN DEPT_CODE = 'A' THEN SALARY
               ELSE 0
           END
       ) AS TOTAL_SALARY
FROM EMPLOYEE;
```

### 실행 과정

| NAME | DEPT_CODE | SALARY | CASE 반환값 |
|---|---|---:|---:|
| KIM | A | 3000000 | 3000000 |
| LEE | B | 2500000 | 0 |
| PARK | A | 4000000 | 4000000 |
| CHOI | C | 5000000 | 0 |
| HAN | D | 2000000 | 0 |

```text
SUM(3000000, 0, 4000000, 0, 0)

= 7000000
```

위 표현은 계산 과정을 나타낸 것이며 실제 SUM() 함수는 하나의 표현식을 인수로 받는다.

### 22-2. 부서별 직원 수를 하나의 행으로 조회

```sql
SELECT SUM(
           CASE WHEN DEPT_CODE = 'A' THEN 1 ELSE 0 END
       ) AS A_COUNT,
       SUM(
           CASE WHEN DEPT_CODE = 'B' THEN 1 ELSE 0 END
       ) AS B_COUNT,
       SUM(
           CASE WHEN DEPT_CODE = 'C' THEN 1 ELSE 0 END
       ) AS C_COUNT
FROM EMPLOYEE;
```

### 실행 결과

| A_COUNT | B_COUNT | C_COUNT |
|---:|---:|---:|
| 2 | 1 | 1 |

### 실행 원리

```text
조건 만족   → 1 반환
조건 불만족 → 0 반환
              ↓
           SUM() 계산
              ↓
       조건을 만족하는 행의 개수
```

조회된 행 자체가 없다면 SUM()은 NULL을 반환한다.

결과가 반드시 0이어야 한다면 NVL()을 함께 사용한다.

```sql
NVL(SUM(CASE WHEN DEPT_CODE = 'A' THEN 1 ELSE 0 END), 0)
```

---

## 23. CASE와 COUNT() 집계 함수

COUNT(표현식)은 NULL이 아닌 값의 개수를 계산한다.

이러한 특징을 이용하여 조건을 만족하는 행의 개수를 조회할 수 있다.

### EX :

```sql
SELECT COUNT(
           CASE
               WHEN DEPT_CODE = 'A' THEN 1
           END
       ) AS A_COUNT
FROM EMPLOYEE;
```

### 실행 과정

| NAME | DEPT_CODE | CASE 반환값 |
|---|---|---|
| KIM | A | 1 |
| LEE | B | NULL |
| PARK | A | 1 |
| CHOI | C | NULL |
| HAN | D | NULL |

### 실행 결과

```text
2
```

조건을 만족하지 않는 경우 ELSE가 생략되어 있으므로 NULL을 반환한다.

COUNT()는 NULL을 제외하고 계산한다.

### 잘못된 사용 방법

```sql
SELECT COUNT(
           CASE
               WHEN DEPT_CODE = 'A' THEN 1
               ELSE 0
           END
       )
FROM EMPLOYEE;
```

### 실행 결과

```text
5
```

COUNT()는 0도 NULL이 아닌 값으로 취급하기 때문에 모든 행을 계산한다.

### SUM()과 COUNT() 비교

| SQL | 실행 결과 |
|---|---:|
| `SUM(CASE WHEN DEPT_CODE = 'A' THEN 1 ELSE 0 END)` | 2 |
| `COUNT(CASE WHEN DEPT_CODE = 'A' THEN 1 END)` | 2 |
| `COUNT(CASE WHEN DEPT_CODE = 'A' THEN 1 ELSE 0 END)` | 5 |

### 핵심

- SUM()은 반환된 숫자를 합산한다.
- COUNT()는 NULL이 아닌 값의 개수를 계산한다.
- SUM()을 이용한 조건부 개수 계산에서는 ELSE 0을 사용한다.
- COUNT()를 이용한 조건부 개수 계산에서는 ELSE를 생략하거나 ELSE NULL을 사용한다.
- 조회된 행이 없다면 COUNT()는 0, SUM()은 NULL을 반환한다.

---

## 24. CASE와 AVG() 집계 함수

=> 특정 조건을 만족하는 데이터의 평균을 계산할 수 있다.

### EX : A 부서의 평균 급여

```sql
SELECT AVG(
           CASE
               WHEN DEPT_CODE = 'A' THEN SALARY
           END
       ) AS AVG_SALARY
FROM EMPLOYEE;
```

### 실행 과정

```text
A 부서 급여 : 3000000, 4000000

나머지 부서 : NULL

(3000000 + 4000000) / 2

= 3500000
```

### ELSE 0을 사용하는 경우

```sql
SELECT AVG(
           CASE
               WHEN DEPT_CODE = 'A' THEN SALARY
               ELSE 0
           END
       ) AS AVG_SALARY
FROM EMPLOYEE;
```

### 실행 과정

```text
(3000000 + 0 + 4000000 + 0 + 0) / 5

= 1400000
```

### 비교

| 사용 방법 | 실행 결과 |
|---|---:|
| AVG(CASE ... THEN SALARY END) | 3500000 |
| AVG(CASE ... THEN SALARY ELSE 0 END) | 1400000 |

특정 조건을 만족하는 데이터만 평균을 계산하려면 조건을 만족하지 않는 데이터를 NULL로 반환해야 한다.

---

## 25. CASE와 MAX(), MIN() 집계 함수

=> 조건을 만족하는 데이터의 최댓값 또는 최솟값을 계산할 수 있다.

### EX :

```sql
SELECT MAX(
           CASE
               WHEN DEPT_CODE = 'A' THEN SALARY
           END
       ) AS MAX_SALARY,
       MIN(
           CASE
               WHEN DEPT_CODE = 'A' THEN SALARY
           END
       ) AS MIN_SALARY
FROM EMPLOYEE;
```

### 실행 결과

| MAX_SALARY | MIN_SALARY |
|---:|---:|
| 4000000 | 3000000 |

### 조건의 존재 여부 확인

```sql
SELECT DEPT_CODE,
       CASE
           WHEN MAX(
               CASE
                   WHEN SALARY >= 4000000 THEN 1
                   ELSE 0
               END
           ) = 1 THEN '대상 존재'
           ELSE '대상 없음'
       END AS RESULT
FROM EMPLOYEE
GROUP BY DEPT_CODE;
```

### 실행 결과

| DEPT_CODE | RESULT |
|---|---|
| A | 대상 존재 |
| B | 대상 없음 |
| C | 대상 존재 |
| D | 대상 없음 |

### 실행 원리

```text
A 부서

KIM  : 3000000 → 0
PARK : 4000000 → 1

MAX(0, 1) → 1

1 = 1 → TRUE

'대상 존재' 반환
```

MAX()와 CASE를 함께 사용하면 그룹 내에 특정 조건을 만족하는 행이 하나라도 존재하는지 확인할 수 있다.

---

## 26. DECODE()와 집계 함수

DECODE()도 CASE와 마찬가지로 집계 함수와 함께 사용할 수 있다.

### 26-1. SUM()과 DECODE()

```sql
SELECT SUM(
           DECODE(DEPT_CODE, 'A', SALARY, 0)
       ) AS TOTAL_SALARY
FROM EMPLOYEE;
```

### 실행 결과

```text
7000000
```

### 동일한 목적의 CASE

```sql
SELECT SUM(
           CASE
               WHEN DEPT_CODE = 'A' THEN SALARY
               ELSE 0
           END
       )
FROM EMPLOYEE;
```

### 26-2. COUNT()와 DECODE()

```sql
SELECT COUNT(
           DECODE(DEPT_CODE, 'A', 1, NULL)
       ) AS A_COUNT
FROM EMPLOYEE;
```

### 실행 결과

```text
2
```

### 26-3. 여러 조건을 컬럼으로 표현

```sql
SELECT SUM(DECODE(DEPT_CODE, 'A', 1, 0)) AS A_COUNT,
       SUM(DECODE(DEPT_CODE, 'B', 1, 0)) AS B_COUNT,
       SUM(DECODE(DEPT_CODE, 'C', 1, 0)) AS C_COUNT,
       SUM(DECODE(DEPT_CODE, 'D', 1, 0)) AS D_COUNT
FROM EMPLOYEE;
```

### 실행 결과

| A_COUNT | B_COUNT | C_COUNT | D_COUNT |
|---:|---:|---:|---:|
| 2 | 1 | 1 | 1 |

이러한 방식은 행 형태의 데이터를 조건별 컬럼 형태로 표현할 때 사용할 수 있다.

Oracle에서는 PIVOT 문법도 사용할 수 있다.

---

## 27. CASE와 GROUP BY

=> CASE를 사용하여 데이터를 특정 조건에 따라 분류한 후 그룹별로 집계할 수 있다.

### EX : 급여 구간별 직원 수 조회

```sql
SELECT CASE
           WHEN SALARY >= 4000000 THEN '고급여'
           WHEN SALARY >= 3000000 THEN '중급여'
           ELSE '저급여'
       END AS SALARY_GROUP,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMPLOYEE
GROUP BY CASE
             WHEN SALARY >= 4000000 THEN '고급여'
             WHEN SALARY >= 3000000 THEN '중급여'
             ELSE '저급여'
         END;
```

### 실행 결과

| SALARY_GROUP | EMPLOYEE_COUNT |
|---|---:|
| 고급여 | 2 |
| 중급여 | 1 |
| 저급여 | 2 |

### 실행 과정

```text
EMPLOYEE 데이터 조회
        ↓
CASE를 사용하여 급여 구간 분류
        ↓
GROUP BY를 사용하여 그룹 생성
        ↓
COUNT(*)를 사용하여 그룹별 행 개수 계산
        ↓
최종 결과 반환
```

### 주의 사항

Oracle 19c에서는 SELECT절에서 지정한 별칭을 동일한 쿼리의 GROUP BY절에서 직접 사용할 수 없다.

### 잘못된 사용 방법 (Oracle 19c 기준)

```sql
SELECT CASE
           WHEN SALARY >= 4000000 THEN '고급여'
           ELSE '기타'
       END AS SALARY_GROUP,
       COUNT(*)
FROM EMPLOYEE
GROUP BY SALARY_GROUP;
```

SALARY_GROUP이라는 실제 컬럼이 존재하지 않는다는 가정에서 오류가 발생한다.

### 해결 방법 : 인라인 뷰 사용

```sql
SELECT SALARY_GROUP,
       COUNT(*) AS EMPLOYEE_COUNT
FROM (
    SELECT CASE
               WHEN SALARY >= 4000000 THEN '고급여'
               WHEN SALARY >= 3000000 THEN '중급여'
               ELSE '저급여'
           END AS SALARY_GROUP
    FROM EMPLOYEE
)
GROUP BY SALARY_GROUP;
```

CASE 표현식을 반복해서 작성하지 않아도 되므로 가독성을 높일 수 있다.

---

## 28. CASE와 HAVING

=> 그룹별 집계 결과에 조건을 적용할 때 사용할 수 있다.

### EX : 급여가 400만원 이상인 직원이 존재하는 부서 조회

```sql
SELECT DEPT_CODE,
       COUNT(*) AS EMPLOYEE_COUNT
FROM EMPLOYEE
GROUP BY DEPT_CODE
HAVING SUM(
           CASE
               WHEN SALARY >= 4000000 THEN 1
               ELSE 0
           END
       ) >= 1;
```

### 실행 결과

| DEPT_CODE | EMPLOYEE_COUNT |
|---|---:|
| A | 2 |
| C | 1 |

### 실행 과정

```text
부서별 그룹 생성
        ↓
CASE로 조건 만족 여부 확인
        ↓
SUM()으로 조건을 만족하는 직원 수 계산
        ↓
HAVING으로 1명 이상인 부서만 조회
```

위 예제에서는 부서 전체 직원 수를 반환한다.

급여 조건을 만족하는 직원 수만 반환하려면 SELECT절에도 조건부 집계를 사용해야 한다.

---

## 29. CASE와 ORDER BY

=> 특정 조건에 따라 사용자가 원하는 정렬 순서를 지정할 수 있다.

### 29-1. 사용자 정의 정렬

```sql
SELECT NAME,
       DEPT_CODE
FROM EMPLOYEE
ORDER BY CASE DEPT_CODE
             WHEN 'C' THEN 1
             WHEN 'A' THEN 2
             WHEN 'B' THEN 3
             ELSE 4
         END ASC,
         NAME ASC;
```

### 정렬 우선순위

| DEPT_CODE | 정렬값 |
|---|---:|
| C | 1 |
| A | 2 |
| B | 3 |
| 나머지 | 4 |

### 실행 결과

| NAME | DEPT_CODE |
|---|---|
| CHOI | C |
| KIM | A |
| PARK | A |
| LEE | B |
| HAN | D |

### 29-2. 특정 상태를 우선적으로 정렬

```sql
SELECT ORDER_ID,
       STATUS
FROM ORDERS
ORDER BY CASE STATUS
             WHEN 'FAIL' THEN 1
             WHEN 'WAIT' THEN 2
             WHEN 'RUN' THEN 3
             WHEN 'COMPLETE' THEN 4
             ELSE 5
         END,
         ORDER_ID;
```

실패한 주문을 가장 먼저 표시하고 완료된 주문은 뒤에 표시할 수 있다.

### 29-3. NULL 데이터 정렬

```sql
SELECT NAME,
       BONUS
FROM EMPLOYEE
ORDER BY CASE
             WHEN BONUS IS NULL THEN 1
             ELSE 0
         END,
         BONUS DESC;
```

### 동일한 목적의 NULLS LAST

```sql
SELECT NAME,
       BONUS
FROM EMPLOYEE
ORDER BY BONUS DESC NULLS LAST;
```

단순한 NULL 정렬은 NULLS FIRST 또는 NULLS LAST를 사용하는 것이 간결하다.

---

## 30. CASE와 WHERE

CASE는 WHERE절에서도 사용할 수 있다.

단, Oracle 19c SQL에서 CASE는 값을 반환하는 표현식이므로 반환값을 조건과 비교해야 한다.

### EX :

```sql
SELECT *
FROM EMPLOYEE
WHERE CASE
          WHEN SALARY >= 4000000 THEN 1
          ELSE 0
      END = 1;
```

### 실행 결과

| NAME | SALARY |
|---|---:|
| PARK | 4000000 |
| CHOI | 5000000 |

### 일반 조건으로 표현

```sql
SELECT *
FROM EMPLOYEE
WHERE SALARY >= 4000000;
```

위와 같이 단순한 조건이라면 CASE를 사용하지 않는 것이 가독성과 인덱스 활용 측면에서 유리할 수 있다.

---

## 31. CASE와 UPDATE

=> 조건에 따라 서로 다른 값을 실제 데이터에 저장할 수 있다.

### EX :

```sql
UPDATE EMPLOYEE
SET SALARY = CASE
                 WHEN DEPT_CODE = 'A' THEN SALARY * 1.1
                 WHEN DEPT_CODE = 'B' THEN SALARY * 1.2
                 ELSE SALARY
             END
WHERE DEPT_CODE IN ('A', 'B');
```

### 변경 결과

| NAME | 기존 SALARY | 변경 SALARY |
|---|---:|---:|
| KIM | 3000000 | 3300000 |
| LEE | 2500000 | 3000000 |
| PARK | 4000000 | 4400000 |
| CHOI | 5000000 | 5000000 |
| HAN | 2000000 | 2000000 |

### 트랜잭션 처리

```sql
COMMIT;
```

변경 내용을 확정한다.

```sql
ROLLBACK;
```

COMMIT하기 전이라면 변경 내용을 취소할 수 있다.

### SELECT와 UPDATE의 차이

| 구분 | SELECT + CASE | UPDATE + CASE |
|---|---|---|
| 조회 결과 변경 | O | 변경된 데이터 조회 시 반영 |
| 실제 데이터 변경 | X | O |
| COMMIT 필요 여부 | X | 트랜잭션 상황에 따라 필요 |
| 사용 목적 | 데이터 분류 및 출력 | 실제 데이터 수정 |

UPDATE문을 실행하기 전에는 WHERE절의 조건과 변경 대상을 반드시 확인해야 한다.

---

## 32. CASE 중첩 사용

CASE 표현식 내부에 또 다른 CASE 표현식을 사용할 수 있다.

### EX :

```sql
SELECT NAME,
       DEPT_CODE,
       SALARY,
       CASE
           WHEN DEPT_CODE = 'A' THEN
               CASE
                   WHEN SALARY >= 4000000 THEN 'A-1'
                   ELSE 'A-2'
               END
           WHEN DEPT_CODE = 'B' THEN
               CASE
                   WHEN SALARY >= 3000000 THEN 'B-1'
                   ELSE 'B-2'
               END
           ELSE '기타'
       END AS GRADE
FROM EMPLOYEE;
```

### 실행 결과

| NAME | DEPT_CODE | SALARY | GRADE |
|---|---|---:|---|
| KIM | A | 3000000 | A-2 |
| LEE | B | 2500000 | B-2 |
| PARK | A | 4000000 | A-1 |
| CHOI | C | 5000000 | 기타 |
| HAN | D | 2000000 | 기타 |

### AND 조건을 사용한 방법

```sql
SELECT NAME,
       CASE
           WHEN DEPT_CODE = 'A'
            AND SALARY >= 4000000 THEN 'A-1'
           WHEN DEPT_CODE = 'A' THEN 'A-2'
           WHEN DEPT_CODE = 'B'
            AND SALARY >= 3000000 THEN 'B-1'
           WHEN DEPT_CODE = 'B' THEN 'B-2'
           ELSE '기타'
       END AS GRADE
FROM EMPLOYEE;
```

중첩된 CASE가 많아지면 가독성이 떨어질 수 있으므로 AND, OR 등의 조건으로 간결하게 표현할 수 있는지 확인하는 것이 좋다.

---

## 33. CASE와 변환 함수 중첩 사용

### 33-1. TO_CHAR()와 CASE

```sql
SELECT NAME,
       CASE
           WHEN BONUS IS NULL THEN '미등록'
           ELSE TO_CHAR(BONUS, 'FM999,999,990') || '원'
       END AS BONUS
FROM EMPLOYEE;
```

### 실행 결과

| NAME | BONUS |
|---|---|
| KIM | 500,000원 |
| LEE | 미등록 |
| PARK | 1,000,000원 |
| CHOI | 미등록 |
| HAN | 200,000원 |

숫자를 문자열로 변환하여 CASE의 반환 자료형을 통일한다.

### 33-2. TO_DATE()와 CASE

```sql
SELECT ORDER_ID,
       CASE
           WHEN ORDER_DATE >= TO_DATE('2026-01-01', 'YYYY-MM-DD')
               THEN '2026년 이후'
           ELSE '2026년 이전'
       END AS ORDER_GROUP
FROM ORDERS;
```

### DATE 리터럴을 사용하는 방법

```sql
SELECT ORDER_ID,
       CASE
           WHEN ORDER_DATE >= DATE '2026-01-01'
               THEN '2026년 이후'
           ELSE '2026년 이전'
       END AS ORDER_GROUP
FROM ORDERS;
```

ORDER_DATE가 DATE 자료형이라면 날짜 자료형끼리 비교하는 것이 좋다.

위 예제는 ORDER_DATE가 NULL이 아닌 경우를 가정한다.

### 33-3. ROUND()와 CASE

```sql
SELECT NAME,
       ROUND(
           CASE
               WHEN DEPT_CODE = 'A' THEN SALARY * 1.15
               ELSE SALARY * 1.05
           END,
           0
       ) AS NEW_SALARY
FROM EMPLOYEE;
```

CASE에서 조건에 따른 값을 먼저 반환하고 ROUND()를 사용하여 최종 결과를 반올림한다.

---

## 34. CASE 사용 시 자료형 주의 사항

CASE의 THEN과 ELSE에서 반환하는 값은 Oracle의 자료형 호환 규칙을 만족해야 한다.

### 잘못된 사용 방법

```sql
SELECT CASE
           WHEN BONUS IS NULL THEN '미등록'
           ELSE BONUS
       END
FROM EMPLOYEE;
```

BONUS가 NUMBER 자료형인 경우 문자열과 숫자의 자료형 불일치로 오류가 발생할 수 있다.

### 대표적인 오류

```text
ORA-00932: inconsistent datatypes
```

### 올바른 사용 방법

```sql
SELECT CASE
           WHEN BONUS IS NULL THEN '미등록'
           ELSE TO_CHAR(BONUS)
       END
FROM EMPLOYEE;
```

### 반환 자료형별 사용 예시

| 반환 자료형 | 사용 예시 |
|---|---|
| NUMBER | `CASE WHEN BONUS IS NULL THEN 0 ELSE BONUS END` |
| VARCHAR2 | `CASE WHEN BONUS IS NULL THEN '미등록' ELSE TO_CHAR(BONUS) END` |
| DATE | `CASE WHEN END_DATE IS NULL THEN SYSDATE ELSE END_DATE END` |

반환값을 동일한 자료형으로 작성하거나 명시적 형변환을 사용하는 것이 좋다.

---

## 35. DECODE()와 CASE의 차이

| 구분 | DECODE() | 단순 CASE | 검색 CASE |
|---|---|---|---|
| 종류 | 함수 | 표현식 | 표현식 |
| SQL 표준 | X | O | O |
| Oracle 지원 | O | O | O |
| 동등 비교 | O | O | O |
| 범위 조건 | 직접 사용 불가 | 직접 사용 불가 | O |
| BETWEEN | 직접 사용 불가 | 직접 사용 불가 | O |
| LIKE | 직접 사용 불가 | 직접 사용 불가 | O |
| AND, OR | 직접 사용 불가 | 직접 사용 불가 | O |
| 여러 컬럼 조건 | 제한적 | 제한적 | O |
| NULL과 NULL 동등 비교 | 일치 | 불일치 | IS NULL 사용 |
| 기본값 | 마지막 매개변수 | ELSE | ELSE |
| 기본값 생략 | NULL 반환 | NULL 반환 | NULL 반환 |
| 집계 함수 중첩 | O | O | O |
| 단락 평가 | 비교값 평가 시 지원 | 지원 | 지원 |
| 복잡한 조건 가독성 | 낮음 | 보통 | 높음 |
| 최대 구성 요소 수 | 255개 | 65535개 | 65535개 |

CASE의 최대 구성 요소 수에는 WHEN, THEN, ELSE 등의 표현식이 포함된다.

### DECODE() 사용 예시

```sql
DECODE(
    STATUS,
    'W', '대기',
    'P', '진행 중',
    'C', '완료',
    '기타'
)
```

### 단순 CASE 사용 예시

```sql
CASE STATUS
    WHEN 'W' THEN '대기'
    WHEN 'P' THEN '진행 중'
    WHEN 'C' THEN '완료'
    ELSE '기타'
END
```

### 검색 CASE 사용 예시

```sql
CASE
    WHEN STATUS = 'W' THEN '대기'
    WHEN STATUS = 'P' THEN '진행 중'
    WHEN STATUS = 'C' THEN '완료'
    ELSE '기타'
END
```

---

## 36. CASE와 NULL 처리 함수 비교

### NVL()

```sql
NVL(BONUS, 0)
```

```sql
CASE
    WHEN BONUS IS NULL THEN 0
    ELSE BONUS
END
```

### NVL2()

```sql
NVL2(BONUS, '등록', '미등록')
```

```sql
CASE
    WHEN BONUS IS NOT NULL THEN '등록'
    ELSE '미등록'
END
```

### NULLIF()

```sql
NULLIF(QUANTITY, 0)
```

```sql
CASE
    WHEN QUANTITY = 0 THEN NULL
    ELSE QUANTITY
END
```

### COALESCE()

```sql
COALESCE(MOBILE_PHONE, HOME_PHONE, '미등록')
```

```sql
CASE
    WHEN MOBILE_PHONE IS NOT NULL THEN MOBILE_PHONE
    WHEN HOME_PHONE IS NOT NULL THEN HOME_PHONE
    ELSE '미등록'
END
```

위 예제들은 자료형이 호환된다는 가정에서 동일한 목적을 수행한다.

단순한 NULL 처리라면 NULL 처리 함수를 사용하고, 여러 조건이 포함된 복잡한 처리라면 CASE를 사용하는 것이 좋다.

---

## 37. 상황별 사용 방법

| 사용 상황 | 권장 문법 |
|---|---|
| 코드에 따른 명칭 반환 | DECODE(), 단순 CASE |
| 상태 코드 변환 | DECODE(), 단순 CASE |
| 급여 및 점수 등급 분류 | 검색 CASE |
| 날짜 범위 분류 | 검색 CASE |
| 여러 컬럼 조건 비교 | 검색 CASE |
| 문자열 패턴 분류 | CASE + LIKE |
| 여러 값의 그룹 분류 | CASE + IN |
| NULL을 기본값으로 대체 | NVL(), COALESCE() |
| NULL 여부에 따른 결과 반환 | NVL2(), 검색 CASE |
| 조건별 합계 계산 | SUM() + CASE |
| 조건별 개수 계산 | COUNT() + CASE |
| 조건별 평균 계산 | AVG() + CASE |
| 그룹 내 조건 존재 여부 | MAX() + CASE |
| 조건에 따른 그룹 생성 | GROUP BY + CASE |
| 그룹별 조건 필터링 | HAVING + CASE |
| 사용자 정의 정렬 | ORDER BY + CASE |
| 조건별 실제 데이터 수정 | UPDATE + CASE |
| 복잡한 조건 처리 | 검색 CASE |

---

## 38. 자주 발생하는 실수

### 38-1. 비교 연산자 누락

잘못된 문법

```sql
CASE
    WHEN STATUS 'SALE' THEN '판매 중'
    ELSE '기타'
END
```

올바른 문법

```sql
CASE
    WHEN STATUS = 'SALE' THEN '판매 중'
    ELSE '기타'
END
```

검색 CASE에서는 WHEN 뒤에 조건식을 작성해야 한다.

### 38-2. END 누락

잘못된 문법

```sql
CASE
    WHEN STATUS = 'SALE' THEN '판매 중'
    ELSE '기타'
```

올바른 문법

```sql
CASE
    WHEN STATUS = 'SALE' THEN '판매 중'
    ELSE '기타'
END
```

CASE 표현식은 반드시 END로 종료해야 한다.

### 38-3. NULL을 일반 비교 연산자로 비교

잘못된 문법

```sql
CASE
    WHEN BONUS = NULL THEN 0
    ELSE BONUS
END
```

올바른 문법

```sql
CASE
    WHEN BONUS IS NULL THEN 0
    ELSE BONUS
END
```

### 38-4. 조건 순서 오류

잘못된 문법

```sql
CASE
    WHEN SCORE >= 60 THEN 'D'
    WHEN SCORE >= 80 THEN 'B'
    WHEN SCORE >= 90 THEN 'A'
    ELSE 'F'
END
```

올바른 문법

```sql
CASE
    WHEN SCORE >= 90 THEN 'A'
    WHEN SCORE >= 80 THEN 'B'
    WHEN SCORE >= 60 THEN 'D'
    ELSE 'F'
END
```

### 38-5. COUNT()에서 ELSE 0 사용

잘못된 사용 방법

```sql
COUNT(CASE WHEN STATUS = 'SALE' THEN 1 ELSE 0 END)
```

올바른 사용 방법

```sql
COUNT(CASE WHEN STATUS = 'SALE' THEN 1 END)
```

또는

```sql
SUM(CASE WHEN STATUS = 'SALE' THEN 1 ELSE 0 END)
```

### 38-6. 단순 CASE와 검색 CASE 문법 혼용

잘못된 문법

```sql
CASE STATUS
    WHEN STATUS = 'SALE' THEN '판매 중'
    ELSE '기타'
END
```

올바른 단순 CASE

```sql
CASE STATUS
    WHEN 'SALE' THEN '판매 중'
    ELSE '기타'
END
```

올바른 검색 CASE

```sql
CASE
    WHEN STATUS = 'SALE' THEN '판매 중'
    ELSE '기타'
END
```

---

## 39. 실무에서 DECODE()와 CASE 사용 기준

### DECODE()

- 단순한 코드값 변환에 사용할 수 있다.
- 기존 Oracle 시스템의 SQL에서 자주 볼 수 있다.
- 간단한 동등 비교를 짧게 표현할 수 있다.
- 복잡한 조건에서는 가독성이 떨어질 수 있다.

### CASE

- SQL 표준 문법이다.
- 다른 DBMS에서도 사용할 수 있다.
- 다양한 비교 연산자와 논리 연산자를 사용할 수 있다.
- 조건부 집계에 활용할 수 있다.
- 복잡한 조건을 명확하게 표현할 수 있다.
- 신규 SQL 작성 시 일반적으로 우선 고려하기 좋은 문법이다.

### 성능 차이

DECODE()와 CASE 중 하나가 항상 더 빠르다고 단정할 수 없다.

실제 성능은 다음 요소에 따라 달라질 수 있다.

- 데이터의 개수
- 조건의 복잡성
- 함수의 사용 위치
- 인덱스 구성
- Oracle 옵티마이저
- 실행 계획

단순히 함수의 성능만 비교하기보다는 SQL의 가독성, 유지보수성, 실행 계획을 함께 고려해야 한다.

---

## 40. 전체 핵심 정리

| 문법 | 설명 |
|---|---|
| DECODE(A, B, C, D) | A와 B가 같으면 C, 다르면 D 반환 |
| CASE A WHEN B THEN C END | A와 B가 같으면 C 반환 |
| CASE WHEN 조건 THEN A ELSE B END | 조건이 TRUE이면 A, 아니면 B 반환 |
| SUM(CASE WHEN 조건 THEN 1 ELSE 0 END) | 조건을 만족하는 행의 개수 계산 |
| COUNT(CASE WHEN 조건 THEN 1 END) | 조건을 만족하는 행의 개수 계산 |
| SUM(CASE WHEN 조건 THEN 컬럼 ELSE 0 END) | 조건을 만족하는 데이터의 합계 |
| AVG(CASE WHEN 조건 THEN 컬럼 END) | 조건을 만족하는 데이터의 평균 |
| MAX(CASE WHEN 조건 THEN 1 ELSE 0 END) | 그룹 내 조건 만족 여부 확인 |
| GROUP BY CASE | 조건에 따른 그룹 생성 |
| ORDER BY CASE | 조건에 따른 정렬 순서 지정 |
| UPDATE SET 컬럼 = CASE | 조건에 따른 실제 데이터 수정 |

---

## 41. 참고 사항

- DECODE()는 Oracle 고유 함수이다.
- CASE는 SQL 표준 표현식이다.
- CASE는 단순 CASE와 검색 CASE로 구분된다.
- DECODE()와 단순 CASE는 기본적으로 동등 비교를 수행한다.
- 검색 CASE는 다양한 조건식을 사용할 수 있다.
- CASE는 위에서부터 순서대로 조건을 확인한다.
- 처음으로 TRUE인 조건의 반환값을 사용한다.
- 조건이 FALSE 또는 UNKNOWN이면 다음 조건을 확인한다.
- ELSE를 생략하면 일치하는 조건이 없을 때 NULL을 반환한다.
- CASE에서 NULL을 비교할 때는 IS NULL을 사용한다.
- DECODE()는 두 NULL을 동일한 값으로 취급한다.
- CASE는 반드시 END로 종료해야 한다.
- THEN과 ELSE의 반환 자료형에 주의해야 한다.
- CASE는 집계 함수와 함께 조건부 집계를 수행할 수 있다.
- COUNT()는 0도 NULL이 아닌 값으로 계산한다.
- AVG()에서 ELSE 0을 사용하면 평균의 분모가 달라질 수 있다.
- CASE는 GROUP BY, HAVING, ORDER BY 등에서 사용할 수 있다.
- SELECT절에서 CASE를 사용해도 실제 데이터는 변경되지 않는다.
- UPDATE문에서 CASE를 사용하면 실제 데이터를 변경할 수 있다.
- 단순한 조건은 일반 WHERE 조건이나 NULL 처리 함수로 표현하는 것이 좋다.
- 복잡한 조건은 검색 CASE를 사용하는 것이 가독성과 유지보수에 유리하다.
ㄴ
