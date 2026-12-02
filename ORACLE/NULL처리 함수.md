
# Oracle SQL NULL 처리 함수 (Null Handling Function)

## 1. NULL이란?

=> 데이터가 존재하지 않거나, 알 수 없거나, 아직 값이 정해지지 않은 상태를 의미한다.

NULL은 숫자 0이나 공백과는 다른 개념이다.

| 값 | 설명 |
|---|---|
| NULL | 값이 없거나 알 수 없는 상태 |
| 0 | 숫자 0이라는 값이 존재 |
| ' ' | 공백 문자라는 값이 존재 |
| '' | 빈 문자열 (Oracle에서는 NULL로 처리) |
| 'NULL' | NULL이라는 문자열이 존재 |

### NULL의 특징

- NULL은 숫자 0과 다르다.
- NULL은 공백 문자와 다르다.
- Oracle에서는 길이가 0인 문자열을 NULL로 처리한다.
- NULL을 포함한 일반적인 산술 연산의 결과는 NULL이다.
- NULL은 일반적인 비교 연산자로 비교할 수 없다.
- NULL을 확인하려면 IS NULL 또는 IS NOT NULL을 사용한다.

---

## 2. NULL 처리 함수 종류

| 함수 | 설명 |
|---|---|
| `NVL()` | NULL이면 지정한 값으로 대체 |
| `NVL2()` | NULL 여부에 따라 서로 다른 값 반환 |
| `NULLIF()` | 두 값이 같으면 NULL 반환 |
| `COALESCE()` | 여러 값 중 첫 번째 NULL이 아닌 값 반환 |

### 관련 문법

| 문법 | 설명 |
|---|---|
| `IS NULL` | NULL인지 확인 |
| `IS NOT NULL` | NULL이 아닌지 확인 |
| `CASE WHEN` | 조건에 따라 원하는 값 반환 |
| `DECODE()` | 값 비교를 통한 조건 처리 |

IS NULL, IS NOT NULL, CASE는 함수가 아닌 SQL 조건 및 표현식이다.

---

## 3. NULL의 산술 연산

NULL은 알 수 없는 값이므로 NULL과 숫자를 산술 연산하면 결과도 NULL이 된다.

### EX :

```sql
SELECT 100 + NULL,
       100 - NULL,
       100 * NULL,
       100 / NULL
FROM DUAL;
```

### 실행 결과

| 연산 | 결과 |
|---|---|
| 100 + NULL | NULL |
| 100 - NULL | NULL |
| 100 * NULL | NULL |
| 100 / NULL | NULL |
| 0 * NULL | NULL |
| NULL + NULL | NULL |

### 예시 데이터

| EMPLOYEE_ID | SALARY | BONUS |
|---|---:|---:|
| 1 | 3000000 | 500000 |
| 2 | 2500000 | NULL |
| 3 | 4000000 | 1000000 |

```sql
SELECT EMPLOYEE_ID,
       SALARY,
       BONUS,
       SALARY + BONUS AS TOTAL_SALARY
FROM EMPLOYEE;
```

### 실행 결과

| EMPLOYEE_ID | SALARY | BONUS | TOTAL_SALARY |
|---|---:|---:|---:|
| 1 | 3000000 | 500000 | 3500000 |
| 2 | 2500000 | NULL | NULL |
| 3 | 4000000 | 1000000 | 5000000 |

BONUS가 NULL인 경우 SALARY가 존재하더라도 연산 결과는 NULL이 된다.

이러한 문제를 해결하기 위해 NULL 처리 함수를 사용한다.

---

## 4. NULL의 비교 연산

NULL은 값이 없거나 알 수 없는 상태이므로 일반적인 비교 연산의 결과는 UNKNOWN이 된다.

### SQL의 논리 상태 (Three-Valued Logic)

| 상태 | 설명 |
|---|---|
| TRUE | 참 |
| FALSE | 거짓 |
| UNKNOWN | 참인지 거짓인지 알 수 없음 |

### NULL 비교 결과

| 비교 조건 | 결과 |
|---|---|
| `NULL = NULL` | UNKNOWN |
| `NULL = 0` | UNKNOWN |
| `NULL <> 0` | UNKNOWN |
| `NULL > 100` | UNKNOWN |
| `NULL < 100` | UNKNOWN |
| `NULL IS NULL` | TRUE |
| `NULL IS NOT NULL` | FALSE |

WHERE절에서는 조건의 결과가 TRUE인 데이터만 조회한다.

FALSE 또는 UNKNOWN인 데이터는 조회되지 않는다.

### 잘못된 NULL 비교

```sql
SELECT *
FROM EMPLOYEE
WHERE BONUS = NULL;
```

NULL과 일반적인 비교 연산자를 사용했기 때문에 원하는 데이터를 조회할 수 없다.

### 올바른 NULL 비교

```sql
SELECT *
FROM EMPLOYEE
WHERE BONUS IS NULL;
```

---

## 5. IS NULL

=> 특정 컬럼 또는 표현식의 값이 NULL인지 확인하는 조건이다.

### 기본 문법

```sql
컬럼명 IS NULL
```

### EX :

```sql
SELECT *
FROM EMPLOYEE
WHERE BONUS IS NULL;
```

### 실행 결과

| EMPLOYEE_ID | SALARY | BONUS |
|---|---:|---|
| 2 | 2500000 | NULL |

### 실무 사용 예시

```sql
-- 전화번호가 등록되지 않은 회원 조회
SELECT *
FROM USERS
WHERE PHONE_NUMBER IS NULL;
```

```sql
-- 아직 종료되지 않은 작업 조회
SELECT *
FROM JOB
WHERE END_DATE IS NULL;
```

---

## 6. IS NOT NULL

=> 특정 컬럼 또는 표현식의 값이 NULL이 아닌지 확인하는 조건이다.

### 기본 문법

```sql
컬럼명 IS NOT NULL
```

### EX :

```sql
SELECT *
FROM EMPLOYEE
WHERE BONUS IS NOT NULL;
```

### 실행 결과

| EMPLOYEE_ID | SALARY | BONUS |
|---|---:|---:|
| 1 | 3000000 | 500000 |
| 3 | 4000000 | 1000000 |

### 실무 사용 예시

```sql
-- 전화번호가 등록된 회원 조회
SELECT *
FROM USERS
WHERE PHONE_NUMBER IS NOT NULL;
```

### IS NULL과 IS NOT NULL 비교

| 조건 | NULL인 경우 | 값이 존재하는 경우 |
|---|---|---|
| IS NULL | TRUE | FALSE |
| IS NOT NULL | FALSE | TRUE |

---

## 7. NVL() — NULL 값 대체

=> 첫 번째 값이 NULL이면 두 번째 값을 반환하고, NULL이 아니면 첫 번째 값을 반환하는 함수이다.

### 기본 문법

```sql
NVL(대상 데이터, 대체할 데이터)
```

| 매개변수 | 설명 |
|---|---|
| 첫 번째 값 | NULL인지 확인할 대상 |
| 두 번째 값 | 첫 번째 값이 NULL일 때 반환할 값 |

### 실행 원리

```text
          NVL(A, B)
              ↓
        A가 NULL인가?
          /       \
        YES        NO
         ↓          ↓
       B 반환      A 반환
```

### 7-1. 숫자 NULL 처리

```sql
SELECT NVL(NULL, 0)
FROM DUAL;
```

### 실행 결과

```text
0
```

### 7-2. 값이 존재하는 경우

```sql
SELECT NVL(100, 0)
FROM DUAL;
```

### 실행 결과

```text
100
```

첫 번째 값이 NULL이 아니므로 기존 값을 반환한다.

### 7-3. 문자열 NULL 처리

```sql
SELECT NVL(NULL, '미등록')
FROM DUAL;
```

### 실행 결과

```text
미등록
```

### 다양한 사용 방법

| SQL | 실행 결과 |
|---|---|
| `NVL(NULL, 0)` | 0 |
| `NVL(100, 0)` | 100 |
| `NVL(NULL, '미등록')` | 미등록 |
| `NVL('HELLO', '미등록')` | HELLO |
| `NVL('', '미등록')` | 미등록 |
| `NVL(' ', '미등록')` | 공백 |
| `NVL(NULL, NULL)` | NULL |
| `NVL(0, 100)` | 0 |

0은 NULL이 아니므로 대체값인 100이 반환되지 않는다.

---

## 8. NVL() 실무 사용 방법

### 8-1. NULL을 0으로 변환하여 계산

```sql
SELECT EMPLOYEE_ID,
       SALARY,
       BONUS,
       SALARY + NVL(BONUS, 0) AS TOTAL_SALARY
FROM EMPLOYEE;
```

### 실행 결과

| EMPLOYEE_ID | SALARY | BONUS | TOTAL_SALARY |
|---|---:|---:|---:|
| 1 | 3000000 | 500000 | 3500000 |
| 2 | 2500000 | NULL | 2500000 |
| 3 | 4000000 | 1000000 | 5000000 |

### 실행 과정

```text
SALARY = 2500000
BONUS = NULL
        ↓
NVL(BONUS, 0)
        ↓
0
        ↓
2500000 + 0
        ↓
2500000
```

### 8-2. 문자열 기본값 지정

```sql
SELECT USER_ID,
       NVL(PHONE_NUMBER, '미등록') AS PHONE_NUMBER
FROM USERS;
```

### 실행 결과 예시

| USER_ID | PHONE_NUMBER |
|---|---|
| 1 | 010-1234-5678 |
| 2 | 미등록 |
| 3 | 010-9876-5432 |

### 8-3. 날짜 기본값 지정

```sql
SELECT NVL(END_DATE, SYSDATE)
FROM JOB;
```

END_DATE가 NULL이면 현재 날짜와 시간을 반환한다.

### 8-4. 날짜를 문자열로 변환한 후 NULL 처리

```sql
SELECT NVL(
           TO_CHAR(END_DATE, 'YYYY-MM-DD'),
           '미완료'
       ) AS END_DATE
FROM JOB;
```

### 실행 결과 예시

| 기존 END_DATE | 반환값 |
|---|---|
| 2026-12-01 | 2026-12-01 |
| NULL | 미완료 |

TO_CHAR()를 사용하여 날짜를 문자열로 변환한 후 NVL()을 사용한다.

---

## 9. NVL() 사용 시 자료형 주의 사항

NVL()의 두 매개변수는 동일하거나 서로 변환 가능한 자료형이어야 한다.

자료형이 다르면 Oracle이 암시적 형변환을 수행할 수 있다.

### 잘못된 사용 방법

SALARY가 NUMBER 자료형이라고 가정한다.

```sql
SELECT NVL(SALARY, '미등록')
FROM EMPLOYEE;
```

Oracle은 '미등록'이라는 문자열을 숫자로 변환할 수 없기 때문에 오류가 발생할 수 있다.

### 대표적인 오류

```text
ORA-01722: invalid number
```

### 올바른 사용 방법

```sql
SELECT NVL(TO_CHAR(SALARY), '미등록')
FROM EMPLOYEE;
```

### 실행 과정

```text
SALARY (NUMBER)
        ↓
TO_CHAR()
        ↓
VARCHAR2
        ↓
NVL(문자열, '미등록')
        ↓
VARCHAR2 반환
```

### 자료형별 사용 방법

| 대상 자료형 | 사용 예시 |
|---|---|
| NUMBER | `NVL(SALARY, 0)` |
| VARCHAR2 | `NVL(NAME, '미등록')` |
| DATE | `NVL(END_DATE, SYSDATE)` |
| NUMBER를 문자열로 출력 | `NVL(TO_CHAR(SALARY), '미등록')` |
| DATE를 문자열로 출력 | `NVL(TO_CHAR(END_DATE, 'YYYY-MM-DD'), '미완료')` |

---

## 10. NVL2() — NULL 여부에 따른 값 반환

=> 첫 번째 값이 NULL인지 아닌지에 따라 서로 다른 값을 반환하는 함수이다.

### 기본 문법

```sql
NVL2(대상 데이터, NULL이 아닐 때 반환값, NULL일 때 반환값)
```

| 매개변수 | 설명 |
|---|---|
| 첫 번째 값 | NULL인지 확인할 대상 |
| 두 번째 값 | 첫 번째 값이 NULL이 아닐 때 반환 |
| 세 번째 값 | 첫 번째 값이 NULL일 때 반환 |

### 실행 원리

```text
          NVL2(A, B, C)
                ↓
          A가 NULL인가?
            /       \
          YES        NO
           ↓          ↓
         C 반환      B 반환
```

### 10-1. NULL이 아닌 경우

```sql
SELECT NVL2(100, '존재', '미존재')
FROM DUAL;
```

### 실행 결과

```text
존재
```

### 10-2. NULL인 경우

```sql
SELECT NVL2(NULL, '존재', '미존재')
FROM DUAL;
```

### 실행 결과

```text
미존재
```

### 다양한 사용 방법

| SQL | 실행 결과 |
|---|---|
| `NVL2(100, 'Y', 'N')` | Y |
| `NVL2(NULL, 'Y', 'N')` | N |
| `NVL2('HELLO', 1, 0)` | 1 |
| `NVL2(NULL, 1, 0)` | 0 |
| `NVL2(0, 'Y', 'N')` | Y |
| `NVL2('', 'Y', 'N')` | N |

첫 번째 값은 NULL 여부를 확인하는 데 사용한다.

실제로 반환하는 값은 두 번째 또는 세 번째 값이다.

두 번째와 세 번째 값은 서로 호환되는 자료형을 사용하는 것이 좋다.

---

## 11. NVL2() 실무 사용 방법

### 11-1. 보너스 지급 여부 확인

```sql
SELECT EMPLOYEE_ID,
       BONUS,
       NVL2(BONUS, '등록', '미등록') AS BONUS_STATUS
FROM EMPLOYEE;
```

### 실행 결과

| EMPLOYEE_ID | BONUS | BONUS_STATUS |
|---|---:|---|
| 1 | 500000 | 등록 |
| 2 | NULL | 미등록 |
| 3 | 1000000 | 등록 |

### 11-2. NULL 여부에 따른 계산

```sql
SELECT EMPLOYEE_ID,
       NVL2(
           BONUS,
           SALARY + BONUS,
           SALARY
       ) AS TOTAL_SALARY
FROM EMPLOYEE;
```

### 실행 결과

| EMPLOYEE_ID | TOTAL_SALARY |
|---|---:|
| 1 | 3500000 |
| 2 | 2500000 |
| 3 | 5000000 |

BONUS가 존재하면 SALARY + BONUS를 반환하고,
BONUS가 NULL이면 SALARY를 반환한다.

### 11-3. 작업 완료 여부 확인

```sql
SELECT JOB_ID,
       NVL2(END_DATE, '완료', '진행 중') AS STATUS
FROM JOB;
```

END_DATE의 존재 여부에 따라 상태를 반환한다.

실제 업무에서 작업 완료 여부가 종료 날짜로 결정된다는 가정이다.

---

## 12. NVL()과 NVL2()의 차이

| 구분 | NVL() | NVL2() |
|---|---|---|
| 매개변수 개수 | 2개 | 3개 |
| NULL인 경우 | 두 번째 값 반환 | 세 번째 값 반환 |
| NULL이 아닌 경우 | 첫 번째 값 반환 | 두 번째 값 반환 |
| 사용 목적 | NULL 값 대체 | NULL 여부에 따른 조건 처리 |

### NVL()

```sql
SELECT NVL(100, 0)
FROM DUAL;
```

### 실행 결과

```text
100
```

### NVL2()

```sql
SELECT NVL2(100, 1, 0)
FROM DUAL;
```

### 실행 결과

```text
1
```

NVL()은 NULL이 아니면 원래 값을 반환한다.

NVL2()는 NULL이 아니더라도 개발자가 지정한 두 번째 값을 반환한다.

---

## 13. NULLIF() — 두 값 비교 후 NULL 반환

=> 두 값이 같으면 NULL을 반환하고, 다르면 첫 번째 값을 반환하는 함수이다.

### 기본 문법

```sql
NULLIF(값1, 값2)
```

| 매개변수 | 설명 |
|---|---|
| 첫 번째 값 | 비교 대상 및 기본 반환값 |
| 두 번째 값 | 첫 번째 값과 비교할 대상 |

### 실행 원리

```text
          NULLIF(A, B)
                ↓
           A와 B가 같은가?
             /       \
           YES        NO
            ↓          ↓
         NULL 반환    A 반환
```

### 13-1. 두 값이 같은 경우

```sql
SELECT NULLIF(100, 100)
FROM DUAL;
```

### 실행 결과

```text
NULL
```

### 13-2. 두 값이 다른 경우

```sql
SELECT NULLIF(100, 200)
FROM DUAL;
```

### 실행 결과

```text
100
```

### 13-3. 문자열 비교

```sql
SELECT NULLIF('A', 'A'),
       NULLIF('A', 'B')
FROM DUAL;
```

### 실행 결과

| NULLIF('A', 'A') | NULLIF('A', 'B') |
|---|---|
| NULL | A |

### 다양한 사용 방법

| SQL | 실행 결과 |
|---|---|
| `NULLIF(100, 100)` | NULL |
| `NULLIF(100, 200)` | 100 |
| `NULLIF(0, 0)` | NULL |
| `NULLIF(10, 0)` | 10 |
| `NULLIF('A', 'A')` | NULL |
| `NULLIF('A', 'B')` | A |
| `NULLIF(100, NULL)` | 100 |

### 주의 사항

Oracle에서는 NULLIF()의 첫 번째 매개변수에 NULL 리터럴을 직접 지정할 수 없다.

단, 첫 번째 매개변수에 전달한 컬럼의 실제 값이 NULL인 것은 가능하다.

두 값은 비교 가능한 자료형이어야 한다.

---

## 14. NULLIF() 실무 사용 방법

### 14-1. 특정 값을 NULL로 변환

```sql
SELECT NULLIF(QUANTITY, 0)
FROM PRODUCT;
```

### 실행 결과 예시

| QUANTITY | NULLIF(QUANTITY, 0) |
|---:|---:|
| 100 | 100 |
| 50 | 50 |
| 0 | NULL |

특정 값을 NULL로 취급해야 할 때 사용할 수 있다.

단, 실제로 0과 NULL의 의미가 동일한지는 업무 규칙에 따라 판단해야 한다.

### 14-2. 0으로 나누는 오류 방지

다음과 같이 숫자를 0으로 나누면 오류가 발생한다.

```sql
SELECT 100 / 0
FROM DUAL;
```

### 실행 결과

```text
ORA-01476: divisor is equal to zero
```

### NULLIF() 사용

```sql
SELECT 100 / NULLIF(0, 0)
FROM DUAL;
```

### 실행 과정

```text
100 / NULLIF(0, 0)
        ↓
100 / NULL
        ↓
NULL
```

### 실행 결과

```text
NULL
```

### 실무 사용 예시

```sql
SELECT PRODUCT_CODE,
       TOTAL_PRICE / NULLIF(QUANTITY, 0) AS UNIT_PRICE
FROM PRODUCT;
```

QUANTITY가 0이면 NULL로 변환하여 0으로 나누는 오류를 방지한다.

### 실행 결과 예시

| TOTAL_PRICE | QUANTITY | UNIT_PRICE |
|---:|---:|---:|
| 10000 | 10 | 1000 |
| 20000 | 5 | 4000 |
| 10000 | 0 | NULL |

### 14-3. NULLIF()와 NVL() 중첩 사용

```sql
SELECT NVL(
           TOTAL_PRICE / NULLIF(QUANTITY, 0),
           0
       ) AS UNIT_PRICE
FROM PRODUCT;
```

### 실행 과정

```text
QUANTITY가 0
        ↓
NULLIF(QUANTITY, 0)
        ↓
NULL
        ↓
TOTAL_PRICE / NULL
        ↓
NULL
        ↓
NVL(NULL, 0)
        ↓
0
```

단, 계산할 수 없는 값과 실제 계산 결과가 0인 값은 의미가 다르므로 무조건 0으로 대체하지 않도록 주의한다.

---

## 15. COALESCE() — 첫 번째 NULL이 아닌 값 반환

=> 여러 개의 값을 왼쪽부터 확인하여 첫 번째 NULL이 아닌 값을 반환하는 함수이다.

COALESCE는 SQL 표준 함수이다.

### 기본 문법

```sql
COALESCE(값1, 값2, 값3, ...)
```

최소 2개의 매개변수를 사용한다.

### 실행 원리

```text
COALESCE(A, B, C, D)
        ↓
A가 NULL인가?
        ├─ NO → A 반환
        └─ YES
             ↓
        B가 NULL인가?
             ├─ NO → B 반환
             └─ YES
                  ↓
             C가 NULL인가?
                  ├─ NO → C 반환
                  └─ YES → D 반환
```

모든 값이 NULL이면 NULL을 반환한다.

### 15-1. 기본 사용 방법

```sql
SELECT COALESCE(NULL, NULL, 100, 200)
FROM DUAL;
```

### 실행 결과

```text
100
```

### 실행 과정

```text
첫 번째 값 NULL → 다음 값 확인
두 번째 값 NULL → 다음 값 확인
세 번째 값 100  → 반환
네 번째 값 200  → 평가하지 않음
```

### 15-2. 첫 번째 값이 존재하는 경우

```sql
SELECT COALESCE(100, 200, 300)
FROM DUAL;
```

### 실행 결과

```text
100
```

### 15-3. 모든 값이 NULL인 경우

```sql
SELECT COALESCE(
           CAST(NULL AS NUMBER),
           NULL,
           NULL
       )
FROM DUAL;
```

### 실행 결과

```text
NULL
```

### 다양한 사용 방법

| SQL | 실행 결과 |
|---|---|
| `COALESCE(NULL, 100)` | 100 |
| `COALESCE(NULL, NULL, 200)` | 200 |
| `COALESCE(100, 200, 300)` | 100 |
| `COALESCE(NULL, 'A', 'B')` | A |
| `COALESCE('', 'A', 'B')` | A |
| `COALESCE(NULL, 0, 100)` | 0 |

0은 NULL이 아니므로 0이 반환된다.

COALESCE()에 전달하는 값은 서로 호환되는 자료형이어야 한다.

---

## 16. COALESCE() 실무 사용 방법

### 16-1. 여러 연락처 중 하나를 반환

### 예시 데이터

| USER_ID | MOBILE_PHONE | HOME_PHONE | OFFICE_PHONE |
|---|---|---|---|
| 1 | 010-1111-1111 | 02-111-1111 | NULL |
| 2 | NULL | 02-222-2222 | NULL |
| 3 | NULL | NULL | 02-333-3333 |
| 4 | NULL | NULL | NULL |

```sql
SELECT USER_ID,
       COALESCE(
           MOBILE_PHONE,
           HOME_PHONE,
           OFFICE_PHONE,
           '미등록'
       ) AS CONTACT
FROM USERS;
```

### 실행 결과

| USER_ID | CONTACT |
|---|---|
| 1 | 010-1111-1111 |
| 2 | 02-222-2222 |
| 3 | 02-333-3333 |
| 4 | 미등록 |

### 우선순위

```text
휴대전화 번호
      ↓ NULL
집 전화번호
      ↓ NULL
회사 전화번호
      ↓ NULL
'미등록'
```

### 16-2. 상품 가격 우선순위 지정

```sql
SELECT PRODUCT_CODE,
       COALESCE(
           DISCOUNT_PRICE,
           SALE_PRICE,
           ORIGINAL_PRICE
       ) AS FINAL_PRICE
FROM PRODUCT;
```

### 가격 적용 순서

```text
할인 가격
    ↓ NULL
판매 가격
    ↓ NULL
정상 가격
```

### 16-3. 날짜 우선순위 지정

```sql
SELECT COALESCE(
           UPDATE_DATE,
           CREATE_DATE,
           SYSDATE
       ) AS LAST_DATE
FROM PRODUCT;
```

수정 날짜가 존재하면 수정 날짜를 반환하고,
없으면 생성 날짜를 반환한다.

두 날짜가 모두 NULL이면 현재 날짜와 시간을 반환한다.

---

## 17. NVL()과 COALESCE()의 차이

### NVL() 사용

```sql
SELECT NVL(NULL, 100)
FROM DUAL;
```

### COALESCE() 사용

```sql
SELECT COALESCE(NULL, 100)
FROM DUAL;
```

### 실행 결과

```text
100
```

두 함수 모두 NULL을 다른 값으로 대체할 수 있다.

### 여러 개의 NULL 처리

NVL()은 매개변수를 2개만 사용할 수 있기 때문에 여러 값을 처리하려면 중첩해야 한다.

```sql
SELECT NVL(
           NULL,
           NVL(NULL, NVL(NULL, 100))
       )
FROM DUAL;
```

COALESCE()를 사용하면 간결하게 표현할 수 있다.

```sql
SELECT COALESCE(NULL, NULL, NULL, 100)
FROM DUAL;
```

### 비교

| 구분 | NVL() | COALESCE() |
|---|---|---|
| 매개변수 개수 | 2개 | 2개 이상 |
| NULL 처리 | 지정한 값으로 대체 | 첫 번째 NULL이 아닌 값 반환 |
| SQL 표준 | Oracle 고유 함수 | SQL 표준 함수 |
| 단락 평가 | 보장하지 않음 | 지원 |
| 여러 대체값 지정 | 중첩 필요 | 가능 |
| 자료형 결정 | 첫 번째 값의 자료형 등이 영향을 줌 | 전체 인수의 자료형 호환성을 고려 |

### 단락 평가 (Short-Circuit Evaluation)

=> 필요한 결과를 찾으면 이후 표현식을 평가하지 않는 방식이다.

```sql
SELECT COALESCE(100, 1 / 0)
FROM DUAL;
```

### 실행 결과

```text
100
```

첫 번째 값인 100이 NULL이 아니므로 뒤의 1 / 0은 평가하지 않는다.

반면 NVL()은 두 번째 표현식도 평가할 수 있다.

```sql
SELECT NVL(100, 1 / 0)
FROM DUAL;
```

0으로 나누는 오류가 발생할 수 있다.

단, COALESCE()도 전체 표현식의 자료형이 호환되지 않으면 오류가 발생할 수 있다.

### 사용 기준

- 단순한 NULL 대체 : NVL(), COALESCE()
- 여러 값의 우선순위 처리 : COALESCE()
- SQL 표준 문법 사용 : COALESCE()
- NULL 여부에 따른 서로 다른 값 반환 : NVL2()

---

## 18. CASE WHEN을 사용한 NULL 처리

=> 조건에 따라 서로 다른 값을 반환하는 SQL 조건 표현식이다.

NULL 처리 함수의 동작을 CASE WHEN으로 표현할 수 있다.

### 18-1. NVL()과 CASE WHEN

```sql
SELECT NVL(BONUS, 0)
FROM EMPLOYEE;
```

### 동일한 목적의 CASE WHEN

```sql
SELECT CASE
           WHEN BONUS IS NULL THEN 0
           ELSE BONUS
       END AS BONUS
FROM EMPLOYEE;
```

### 18-2. NVL2()와 CASE WHEN

```sql
SELECT NVL2(BONUS, '등록', '미등록')
FROM EMPLOYEE;
```

### 동일한 목적의 CASE WHEN

```sql
SELECT CASE
           WHEN BONUS IS NOT NULL THEN '등록'
           ELSE '미등록'
       END AS BONUS_STATUS
FROM EMPLOYEE;
```

### 18-3. NULLIF()와 CASE WHEN

```sql
SELECT NULLIF(QUANTITY, 0)
FROM PRODUCT;
```

### 동일한 목적의 CASE WHEN

```sql
SELECT CASE
           WHEN QUANTITY = 0 THEN NULL
           ELSE QUANTITY
       END
FROM PRODUCT;
```

### 18-4. COALESCE()와 CASE WHEN

```sql
SELECT COALESCE(MOBILE_PHONE, HOME_PHONE, '미등록')
FROM USERS;
```

### 동일한 목적의 CASE WHEN

```sql
SELECT CASE
           WHEN MOBILE_PHONE IS NOT NULL THEN MOBILE_PHONE
           WHEN HOME_PHONE IS NOT NULL THEN HOME_PHONE
           ELSE '미등록'
       END AS CONTACT
FROM USERS;
```

### 주의 사항

다음과 같이 일반 비교 연산자로 NULL을 확인하면 안 된다.

```sql
CASE
    WHEN BONUS = NULL THEN 0
    ELSE BONUS
END
```

반드시 IS NULL 또는 IS NOT NULL을 사용해야 한다.

---

## 19. DECODE()를 사용한 NULL 처리

=> 특정 값을 다른 값과 비교하여 일치하는 결과를 반환하는 Oracle 함수이다.

### 기본 문법

```sql
DECODE(대상, 비교값, 반환값, 기본값)
```

DECODE()는 일반적인 비교 연산과 다르게 두 NULL을 동일한 값으로 취급한다.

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
SELECT DECODE(BONUS, NULL, 0, BONUS)
FROM EMPLOYEE;
```

### 동일한 목적의 NVL()

```sql
SELECT NVL(BONUS, 0)
FROM EMPLOYEE;
```

### 일반 비교와 DECODE()의 차이

| 비교 방식 | NULL과 NULL 비교 |
|---|---|
| 일반 비교 연산자 `=` | UNKNOWN |
| `IS NULL` | TRUE |
| DECODE() 내부 비교 | 일치하는 것으로 처리 |

단순한 NULL 값 대체는 NVL() 또는 COALESCE()를 사용하는 것이 이해하기 쉽다.

---

## 20. NULL과 문자열 연결 연산자

Oracle에서는 NULL을 포함한 산술 연산과 문자열 연결 연산의 결과가 다르다.

### 산술 연산

```sql
SELECT 100 + NULL
FROM DUAL;
```

### 실행 결과

```text
NULL
```

### 문자열 연결 연산

```sql
SELECT 'HELLO' || NULL
FROM DUAL;
```

### 실행 결과

```text
HELLO
```

### 비교

| SQL | 실행 결과 |
|---|---|
| `100 + NULL` | NULL |
| `'HELLO' || NULL` | HELLO |
| `NULL || 'HELLO'` | HELLO |
| `NULL || NULL` | NULL |
| `CONCAT('HELLO', NULL)` | HELLO |

### 실무 사용 예시

```sql
SELECT CITY || ' ' || ADDRESS AS FULL_ADDRESS
FROM USERS;
```

ADDRESS가 NULL이어도 CITY와 공백은 반환된다.

불필요한 앞뒤 공백을 제거하려면 TRIM()을 함께 사용할 수 있다.

```sql
SELECT TRIM(CITY || ' ' || ADDRESS) AS FULL_ADDRESS
FROM USERS;
```

---

## 21. NULL과 집계 함수

Oracle의 대부분의 집계 함수는 NULL 값을 제외하고 계산한다.

### 대표적인 집계 함수

| 함수 | 설명 | NULL 처리 |
|---|---|---|
| `COUNT(*)` | 전체 행의 개수 | NULL 여부와 관계없이 행을 계산 |
| `COUNT(컬럼)` | 해당 컬럼의 값 개수 | NULL 제외 |
| `COUNT(DISTINCT 컬럼)` | 중복을 제거한 값 개수 | NULL 제외 |
| `SUM()` | 합계 | NULL 제외 |
| `AVG()` | 평균 | NULL 제외 |
| `MAX()` | 최댓값 | NULL 제외 |
| `MIN()` | 최솟값 | NULL 제외 |

### 예시 데이터

| EMPLOYEE_ID | BONUS |
|---|---:|
| 1 | 100 |
| 2 | NULL |
| 3 | 300 |
| 4 | NULL |
| 5 | 500 |

```sql
SELECT COUNT(*) AS TOTAL_COUNT,
       COUNT(BONUS) AS BONUS_COUNT,
       SUM(BONUS) AS TOTAL_BONUS,
       AVG(BONUS) AS AVG_BONUS,
       MAX(BONUS) AS MAX_BONUS,
       MIN(BONUS) AS MIN_BONUS
FROM EMPLOYEE;
```

### 실행 결과

| 함수 | 결과 |
|---|---:|
| COUNT(*) | 5 |
| COUNT(BONUS) | 3 |
| SUM(BONUS) | 900 |
| AVG(BONUS) | 300 |
| MAX(BONUS) | 500 |
| MIN(BONUS) | 100 |

### AVG() 계산 과정

```text
(100 + 300 + 500) / 3

= 900 / 3

= 300
```

NULL은 평균 계산의 분모에도 포함되지 않는다.

---

## 22. AVG()와 NVL() 중첩 사용

NVL()을 집계 함수 내부에 사용하는지 외부에 사용하는지에 따라 결과가 달라질 수 있다.

### 22-1. AVG(컬럼)

```sql
SELECT AVG(BONUS)
FROM EMPLOYEE;
```

### 계산 과정

```text
(100 + 300 + 500) / 3 = 300
```

NULL을 제외한 데이터의 평균을 계산한다.

### 22-2. AVG(NVL(컬럼, 0))

```sql
SELECT AVG(NVL(BONUS, 0))
FROM EMPLOYEE;
```

### 계산 과정

```text
(100 + 0 + 300 + 0 + 500) / 5 = 180
```

NULL을 0으로 변환한 후 평균을 계산한다.

### 22-3. NVL(AVG(컬럼), 0)

```sql
SELECT NVL(AVG(BONUS), 0)
FROM EMPLOYEE;
```

### 계산 과정

```text
AVG(BONUS)
    ↓
300
    ↓
NVL(300, 0)
    ↓
300
```

평균을 먼저 계산한 후 평균 결과가 NULL인 경우에만 0으로 변환한다.

### 비교

| SQL | NULL 처리 방식 | 실행 결과 |
|---|---|---:|
| `AVG(BONUS)` | NULL 제외 후 평균 | 300 |
| `AVG(NVL(BONUS, 0))` | NULL을 0으로 변환 후 평균 | 180 |
| `NVL(AVG(BONUS), 0)` | 평균 결과가 NULL이면 0 반환 | 300 |

### 핵심

```text
AVG(NVL(BONUS, 0))

=> 각 행의 NULL을 처리한 후 평균 계산
```

```text
NVL(AVG(BONUS), 0)

=> 평균 계산 후 최종 결과의 NULL 처리
```

함수의 중첩 위치에 따라 계산 결과가 달라질 수 있으므로 주의해야 한다.

---

## 23. SUM()과 NVL() 중첩 사용

### SUM(NVL(컬럼, 0))

```sql
SELECT SUM(NVL(BONUS, 0))
FROM EMPLOYEE;
```

각 행의 NULL을 0으로 변환한 후 합계를 계산한다.

### NVL(SUM(컬럼), 0)

```sql
SELECT NVL(SUM(BONUS), 0)
FROM EMPLOYEE;
```

합계를 먼저 계산한 후 결과가 NULL이면 0을 반환한다.

### 상황별 비교

| 데이터 상태 | SUM(BONUS) | SUM(NVL(BONUS, 0)) | NVL(SUM(BONUS), 0) |
|---|---:|---:|---:|
| 100, NULL, 300 | 400 | 400 | 400 |
| NULL, NULL | NULL | 0 | 0 |
| 조회된 행이 없음 | NULL | NULL | 0 |

조회된 행이 없다면 내부의 NVL()을 적용할 대상도 존재하지 않는다.

따라서 합계 결과가 반드시 0 또는 숫자가 되어야 한다면 다음과 같이 사용한다.

```sql
SELECT NVL(SUM(BONUS), 0)
FROM EMPLOYEE;
```

위 비교는 GROUP BY 없이 전체 데이터를 집계하는 경우를 기준으로 한다.

GROUP BY에서 해당 그룹 자체가 존재하지 않으면 NVL()을 사용하더라도 새로운 행이 생성되지는 않는다.

---

## 24. COUNT()를 사용한 NULL 개수 조회

### 전체 데이터 개수

```sql
SELECT COUNT(*)
FROM EMPLOYEE;
```

### NULL이 아닌 데이터 개수

```sql
SELECT COUNT(BONUS)
FROM EMPLOYEE;
```

### NULL 데이터 개수

```sql
SELECT COUNT(*) - COUNT(BONUS) AS NULL_COUNT
FROM EMPLOYEE;
```

### 실행 결과

```text
5 - 3 = 2
```

### CASE WHEN을 사용한 방법

```sql
SELECT COUNT(
           CASE
               WHEN BONUS IS NULL THEN 1
           END
       ) AS NULL_COUNT
FROM EMPLOYEE;
```

COUNT()는 NULL을 제외하기 때문에 BONUS가 NULL인 행만 계산한다.

### COUNT() 비교

| SQL | 설명 |
|---|---|
| `COUNT(*)` | 전체 행의 개수 |
| `COUNT(BONUS)` | BONUS가 NULL이 아닌 행의 개수 |
| `COUNT(*) - COUNT(BONUS)` | BONUS가 NULL인 행의 개수 |
| `COUNT(NVL(BONUS, 0))` | NULL을 0으로 대체한 후 행의 개수 계산 |

---

## 25. NULL과 IN, NOT IN

### IN

=> 여러 값 중 하나와 일치하는지 확인하는 조건이다.

```sql
SELECT *
FROM PRODUCT
WHERE PRODUCT_ID IN (1, 2, 3);
```

### NOT IN

=> 지정한 모든 값과 일치하지 않는지 확인하는 조건이다.

```sql
SELECT *
FROM PRODUCT
WHERE PRODUCT_ID NOT IN (1, 2, 3);
```

### NOT IN에 NULL이 포함된 경우

```sql
SELECT *
FROM PRODUCT
WHERE PRODUCT_ID NOT IN (1, 2, NULL);
```

개념적으로 다음 조건과 동일하다.

```sql
WHERE PRODUCT_ID <> 1
AND PRODUCT_ID <> 2
AND PRODUCT_ID <> NULL
```

마지막 비교 조건의 결과가 UNKNOWN이므로 어떤 행도 TRUE가 될 수 없다.

따라서 조회 결과가 존재하지 않는다.

### 서브쿼리에서 발생하는 문제

```sql
SELECT *
FROM PRODUCT
WHERE PRODUCT_ID NOT IN (
    SELECT PRODUCT_ID
    FROM SOLD_PRODUCT
);
```

서브쿼리의 결과에 NULL이 포함되면 원하는 데이터가 조회되지 않을 수 있다.

### 해결 방법 1. NULL 제외

```sql
SELECT *
FROM PRODUCT
WHERE PRODUCT_ID NOT IN (
    SELECT PRODUCT_ID
    FROM SOLD_PRODUCT
    WHERE PRODUCT_ID IS NOT NULL
);
```

### 해결 방법 2. NOT EXISTS 사용

```sql
SELECT *
FROM PRODUCT P
WHERE NOT EXISTS (
    SELECT 1
    FROM SOLD_PRODUCT S
    WHERE S.PRODUCT_ID = P.PRODUCT_ID
);
```

NOT EXISTS는 서브쿼리에 일치하는 행이 존재하는지 확인한다.

따라서 서브쿼리 컬럼에 NULL이 포함되어 있더라도 NOT IN과 같은 문제가 발생하지 않는다.

단, 바깥쪽 PRODUCT_ID가 NULL일 수 있다면 NOT IN과 NOT EXISTS의 결과가 달라질 수 있으므로 주의해야 한다.

---

## 26. NULL과 ORDER BY

Oracle에서는 NULL 값의 정렬 위치를 지정할 수 있다.

### 기본 정렬 방식

| 정렬 방식 | NULL의 기본 위치 |
|---|---|
| ASC | 마지막 |
| DESC | 처음 |

### 26-1. NULLS FIRST

=> NULL 값을 가장 앞에 배치한다.

```sql
SELECT *
FROM EMPLOYEE
ORDER BY BONUS ASC NULLS FIRST;
```

### 실행 결과 예시

```text
NULL
NULL
100
300
500
```

### 26-2. NULLS LAST

=> NULL 값을 가장 뒤에 배치한다.

```sql
SELECT *
FROM EMPLOYEE
ORDER BY BONUS DESC NULLS LAST;
```

### 실행 결과 예시

```text
500
300
100
NULL
NULL
```

### 정렬 방법 비교

| SQL | 정렬 방식 | NULL 위치 |
|---|---|---|
| `ORDER BY BONUS ASC` | 오름차순 | 마지막 |
| `ORDER BY BONUS DESC` | 내림차순 | 처음 |
| `ORDER BY BONUS ASC NULLS FIRST` | 오름차순 | 처음 |
| `ORDER BY BONUS DESC NULLS LAST` | 내림차순 | 마지막 |

NULLS FIRST와 NULLS LAST는 실제 데이터를 변경하지 않고 정렬 위치만 지정한다.

---

## 27. NULL 처리 함수와 변환 함수 중첩 사용

### 27-1. 숫자 출력 형식 지정 및 NULL 처리

```sql
SELECT NVL(
           TO_CHAR(SALARY, 'FM999,999,990'),
           '미등록'
       ) AS SALARY
FROM EMPLOYEE;
```

### 실행 결과 예시

| SALARY | 반환값 |
|---:|---|
| 3000000 | 3,000,000 |
| NULL | 미등록 |

### 실행 과정

```text
SALARY (NUMBER)
        ↓
TO_CHAR()
        ↓
형식이 지정된 문자열 또는 NULL
        ↓
NVL()
        ↓
최종 문자열 반환
```

### 27-2. NULL 처리 후 숫자 형식 지정

```sql
SELECT TO_CHAR(
           NVL(SALARY, 0),
           'FM999,999,990'
       ) || '원'
FROM EMPLOYEE;
```

### 실행 결과 예시

| SALARY | 반환값 |
|---:|---|
| 3000000 | 3,000,000원 |
| NULL | 0원 |

### 27-3. 날짜 형식 지정 및 NULL 처리

```sql
SELECT NVL(
           TO_CHAR(END_DATE, 'YYYY-MM-DD HH24:MI:SS'),
           '미완료'
       ) AS END_DATE
FROM JOB;
```

### 27-4. 문자열을 숫자로 변환 후 NULL 처리

```sql
SELECT NVL(TO_NUMBER(PRICE_TEXT), 0)
FROM PRODUCT;
```

PRICE_TEXT가 NULL이면 0을 반환한다.

단, PRICE_TEXT가 'ABC'처럼 숫자로 변환할 수 없는 문자열이면 오류가 발생한다.

NVL()은 NULL을 처리하는 함수이지 형변환 오류를 처리하는 함수가 아니다.

### 형변환 오류까지 처리하는 방법

```sql
SELECT NVL(
           TO_NUMBER(
               PRICE_TEXT DEFAULT NULL ON CONVERSION ERROR
           ),
           0
       )
FROM PRODUCT;
```

Oracle 12.2 이상에서 사용할 수 있다.

잘못된 문자열을 0으로 처리해도 되는지는 업무 규칙에 따라 판단해야 한다.

---

## 28. NULL 처리 함수와 인덱스

WHERE절에서 컬럼에 NULL 처리 함수를 적용하면 일반 인덱스의 효율적인 사용이 제한될 수 있다.

### EX :

```sql
SELECT *
FROM EMPLOYEE
WHERE NVL(BONUS, 0) = 0;
```

위 SQL은 BONUS가 NULL이거나 0인 데이터를 조회한다.

### 함수 없이 표현하는 방법

```sql
SELECT *
FROM EMPLOYEE
WHERE BONUS = 0
OR BONUS IS NULL;
```

### NULL 데이터만 조회하는 경우

```sql
SELECT *
FROM EMPLOYEE
WHERE BONUS IS NULL;
```

NULL 데이터만 조회하려는 목적이라면 NVL()을 사용할 필요가 없다.

### 주의 사항

- 컬럼에 함수를 적용하면 일반 인덱스 활용이 제한될 수 있다.
- 함수 기반 인덱스가 존재하면 함수가 적용된 조건에서도 인덱스를 사용할 수 있다.
- Oracle의 일반적인 단일 컬럼 B-Tree 인덱스에는 NULL 값만 가진 키가 저장되지 않는다.
- 복합 인덱스에서는 구성 컬럼 중 하나라도 NULL이 아닌 경우 인덱스에 저장될 수 있다.
- 실제 인덱스 사용 여부는 실행 계획을 통해 확인해야 한다.

---

## 29. SELECT절의 NULL 처리와 실제 데이터 변경

NULL 처리 함수는 반환값을 변경하는 함수이다.

SELECT절에서 사용한다고 해서 DB에 저장된 원본 데이터가 변경되는 것은 아니다.

### 조회 결과만 변경

```sql
SELECT NVL(BONUS, 0)
FROM EMPLOYEE;
```

### 실행 과정

```text
DB에 저장된 BONUS = NULL
        ↓
SELECT NVL(BONUS, 0)
        ↓
조회 결과 = 0
        ↓
DB에 저장된 BONUS는 여전히 NULL
```

### 실제 데이터 변경

```sql
UPDATE EMPLOYEE
SET BONUS = 0
WHERE BONUS IS NULL;
```

UPDATE문은 실제 데이터를 변경한다.

변경 내용을 확정하려면 트랜잭션 상황에 따라 COMMIT을 수행한다.

### 비교

| 구분 | SELECT + NVL() | UPDATE |
|---|---|---|
| 조회 결과 변경 | O | 변경된 데이터 조회 시 반영 |
| 실제 데이터 변경 | X | O |
| 데이터 변경 확정 | 필요 없음 | COMMIT 등 트랜잭션 처리 필요 |

---

## 30. NULL 처리 함수 전체 비교

| 함수 | 기본 문법 | 조건 | 반환값 |
|---|---|---|---|
| NVL | `NVL(A, B)` | A가 NULL | B |
| NVL | `NVL(A, B)` | A가 NULL이 아님 | A |
| NVL2 | `NVL2(A, B, C)` | A가 NULL | C |
| NVL2 | `NVL2(A, B, C)` | A가 NULL이 아님 | B |
| NULLIF | `NULLIF(A, B)` | A와 B가 같음 | NULL |
| NULLIF | `NULLIF(A, B)` | A와 B가 다름 | A |
| COALESCE | `COALESCE(A, B, C, ...)` | 왼쪽부터 NULL 확인 | 첫 번째 NULL이 아닌 값 |

### 실행 결과 비교

| 함수 | SQL | 실행 결과 |
|---|---|---|
| NVL | `NVL(NULL, 0)` | 0 |
| NVL | `NVL(100, 0)` | 100 |
| NVL2 | `NVL2(NULL, 1, 0)` | 0 |
| NVL2 | `NVL2(100, 1, 0)` | 1 |
| NULLIF | `NULLIF(100, 100)` | NULL |
| NULLIF | `NULLIF(100, 200)` | 100 |
| COALESCE | `COALESCE(NULL, NULL, 100)` | 100 |
| COALESCE | `COALESCE(100, 200, 300)` | 100 |

---

## 31. 상황별 NULL 처리 함수 선택

| 사용 상황 | 사용할 함수 및 문법 |
|---|---|
| NULL을 0으로 변환 | NVL() |
| NULL을 기본 문자열로 변환 | NVL() |
| NULL 여부에 따라 다른 값 반환 | NVL2() |
| 두 값이 같으면 NULL 반환 | NULLIF() |
| 0으로 나누는 오류 방지 | NULLIF() |
| 여러 값 중 첫 번째 유효한 값 반환 | COALESCE() |
| 여러 대체값에 우선순위 지정 | COALESCE() |
| NULL 데이터만 조회 | IS NULL |
| NULL이 아닌 데이터만 조회 | IS NOT NULL |
| 복잡한 조건에 따른 NULL 처리 | CASE WHEN |
| NULL 데이터 개수 조회 | COUNT(*) - COUNT(컬럼) |
| NULL을 0으로 포함하여 평균 계산 | AVG(NVL(컬럼, 0)) |
| 평균 결과가 NULL이면 0 반환 | NVL(AVG(컬럼), 0) |
| 합계 결과가 NULL이면 0 반환 | NVL(SUM(컬럼), 0) |
| 날짜를 문자열로 변환 후 NULL 처리 | NVL(TO_CHAR()) |
| NULL을 가장 앞에 정렬 | NULLS FIRST |
| NULL을 가장 뒤에 정렬 | NULLS LAST |

---

## 32. 참고 사항

- NULL은 숫자 0이나 공백과 다른 개념이다.
- Oracle에서는 빈 문자열을 NULL로 처리한다.
- NULL을 포함한 일반적인 산술 연산의 결과는 NULL이다.
- NULL과 일반 비교 연산자를 사용하면 UNKNOWN이 발생한다.
- WHERE절에서는 TRUE인 데이터만 조회한다.
- NULL을 비교할 때는 IS NULL 또는 IS NOT NULL을 사용한다.
- NVL()은 NULL인 값을 지정한 값으로 대체한다.
- NVL2()는 NULL 여부에 따라 서로 다른 값을 반환한다.
- NULLIF()는 두 값이 같으면 NULL을 반환한다.
- COALESCE()는 첫 번째 NULL이 아닌 값을 반환한다.
- COALESCE()는 단락 평가를 지원한다.
- NULL 처리 함수의 매개변수는 자료형 호환성을 고려해야 한다.
- COUNT(*)는 NULL 여부와 관계없이 전체 행을 계산한다.
- COUNT(컬럼)은 NULL을 제외하고 계산한다.
- SUM(), AVG(), MAX(), MIN()은 NULL을 제외하고 계산한다.
- 집계 함수 내부와 외부의 NULL 처리는 결과가 다를 수 있다.
- NOT IN의 비교 대상에 NULL이 포함되지 않도록 주의해야 한다.
- NULLS FIRST와 NULLS LAST를 사용하여 NULL의 정렬 위치를 지정할 수 있다.
- SELECT절의 NULL 처리 함수는 실제 저장된 데이터를 변경하지 않는다.
- NULL을 무조건 0으로 대체하지 말고 업무상 NULL과 0의 의미를 구분해야 한다.
- WHERE절에서 NULL 처리 함수를 사용할 때는 인덱스와 성능을 고려해야 한다.
