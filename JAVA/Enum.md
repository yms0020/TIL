
# Java Enum (열거형)

## 1. Enum이란?

Enum은 Enumeration(열거형)의 약자로, 정해진 상수들의 집합을 하나의 자료형으로 정의하는 것이다.

변수가 가질 수 있는 값을 미리 정의하고, 정의된 값만 사용할 수 있도록 제한할 때 사용한다.

Java에서 enum은 단순한 상수의 집합이 아니라 필드, 생성자, 메서드를 가질 수 있는 특별한 클래스이다.

### 대표적인 사용 예시

| 구분 | 사용할 수 있는 값 |
|---|---|
| 요일 | MONDAY, TUESDAY, WEDNESDAY 등 |
| 주문 상태 | READY, PROCESSING, COMPLETED, CANCELLED |
| 사용자 권한 | ADMIN, USER, GUEST |
| 결제 방식 | CARD, CASH, TRANSFER |
| 작업 상태 | WAITING, RUNNING, SUCCESS, FAILED |
| 방향 | NORTH, SOUTH, EAST, WEST |

---

## 2. Enum이 필요한 이유

### 2-1. 문자열을 사용하는 방식

```java
String status = "READY";

status = "COMPLETED";
status = "COMPLETD";
status = "ABC";
```

String 자료형을 사용하면 정의되지 않은 문자열도 저장할 수 있다.

### 문제점

- 오타가 발생해도 컴파일 오류가 발생하지 않는다.
- 정의되지 않은 값을 저장할 수 있다.
- 사용할 수 있는 값의 범위를 파악하기 어렵다.
- 문자열을 직접 비교해야 한다.
- 상태값을 체계적으로 관리하기 어렵다.

### 2-2. 상수를 사용하는 방식

```java
class Status {

    public static final String READY = "READY";
    public static final String PROCESSING = "PROCESSING";
    public static final String COMPLETED = "COMPLETED";
}
```

```java
String status = Status.READY;

status = Status.COMPLETED;
status = "ABC";
```

상수를 정의하여 관리할 수 있지만, 변수의 자료형이 String이므로 정의되지 않은 값도 저장할 수 있다.

### 2-3. Enum을 사용하는 방식

```java
enum Status {

    READY,
    PROCESSING,
    COMPLETED
}
```

```java
Status status = Status.READY;

status = Status.COMPLETED;
status = "ABC";          // 컴파일 오류
status = Status.FAILED;  // 컴파일 오류
```

Status 자료형으로 선언하면 해당 enum에 정의된 상수 또는 null만 대입할 수 있다.

잘못된 값을 컴파일 시점에 확인할 수 있다.

---

## 3. Enum을 사용하는 장점

| 장점 | 설명 |
|---|---|
| 타입 안전성 | 정의되지 않은 값의 대입 방지 |
| 가독성 | 사용할 수 있는 값과 의미를 쉽게 파악 |
| 유지보수성 | 관련된 상수를 하나의 자료형에서 관리 |
| 오타 방지 | 잘못된 상수 이름을 컴파일 시점에 확인 |
| 자동 완성 | IDE에서 정의된 상수를 확인 가능 |
| 확장성 | 필드, 생성자, 메서드 등을 정의 가능 |
| 비교 편의성 | == 연산자를 사용하여 비교 가능 |

---

## 4. Enum 기본 문법

```java
enum 열거형이름 {

    상수1,
    상수2,
    상수3
}
```

### EX :

```java
public enum Status {

    READY,
    PROCESSING,
    COMPLETED,
    FAILED
}
```

### 명명 규칙

| 구분 | 명명 방식 | 예시 |
|---|---|---|
| Enum 이름 | PascalCase | OrderStatus |
| Enum 상수 | UPPER_SNAKE_CASE | PAYMENT_COMPLETED |
| 필드 | camelCase | statusCode |
| 메서드 | camelCase | getStatusCode() |

Enum 상수는 일반적으로 대문자로 작성하며, 여러 단어는 언더바(_)로 구분한다.

---

## 5. Enum 선언 및 사용 방법

### Enum 선언

Status.java

```java
public enum Status {

    READY,
    PROCESSING,
    COMPLETED,
    FAILED
}
```

### Enum 사용

Main.java

```java
public class Main {

    public static void main(String[] args) {

        Status status = Status.READY;

        System.out.println(status);

        status = Status.COMPLETED;

        System.out.println(status);
    }
}
```

### 실행 결과

```text
READY
COMPLETED
```

### 코드 구성

```java
Status status = Status.READY;
```

| 구성 요소 | 설명 |
|---|---|
| Status | Enum 자료형 |
| status | 참조 변수 |
| Status.READY | Status에 정의된 열거형 상수 |
| READY | Status 타입의 인스턴스 |

Enum 상수는 클래스 이름을 통해 접근할 수 있다.

---

## 6. Enum의 내부 구조

Java의 enum은 특별한 형태의 클래스이다.

```java
enum Status {

    READY,
    PROCESSING,
    COMPLETED
}
```

각 enum 상수는 해당 enum 타입의 인스턴스이다.

개념적으로 다음과 같은 구조를 가진다.

```text
Status
 ├─ READY 객체
 ├─ PROCESSING 객체
 └─ COMPLETED 객체
```

각 상수는 public static final 필드로 제공된다.

### 일반 클래스로 표현한 개념적인 구조

```java
class Status {

    public static final Status READY =
        new Status();

    public static final Status PROCESSING =
        new Status();

    public static final Status COMPLETED =
        new Status();

    private Status() {
    }
}
```

위 코드는 enum의 객체 구조를 이해하기 위한 예시이며, 실제 enum의 내부 구현과 완전히 동일한 것은 아니다.

### Enum의 특징

- 모든 enum은 java.lang.Enum 클래스를 암시적으로 상속한다.
- 각 enum 상수는 해당 enum 타입의 인스턴스이다.
- 각 상수는 해당 enum 클래스의 초기화 과정에서 생성된다.
- 동일한 enum 클래스의 같은 상수는 동일한 인스턴스를 참조한다.
- 외부에서 new 키워드로 직접 객체를 생성할 수 없다.
- 다른 클래스를 상속할 수 없다.
- 인터페이스를 구현할 수 있다.

---

## 7. Enum 객체 생성

일반 클래스는 new 키워드를 사용하여 객체를 생성한다.

```java
Car car = new Car();
```

하지만 enum은 new 키워드로 직접 객체를 생성할 수 없다.

```java
Status status = new Status(); // 컴파일 오류
```

이미 정의된 상수를 참조하여 사용한다.

```java
Status status = Status.READY;
```

### 참조 구조

```java
Status status1 = Status.READY;
Status status2 = Status.READY;
Status status3 = Status.COMPLETED;
```

```text
status1 ─────┐
             ├──→ READY 객체
status2 ─────┘

status3 ────────→ COMPLETED 객체
```

status1과 status2는 동일한 enum 상수를 참조한다.

status3은 다른 enum 상수를 참조한다.

---

## 8. Enum 비교 방법

Enum은 == 연산자 또는 equals() 메서드를 사용하여 비교할 수 있다.

### 8-1. == 연산자

```java
Status status = Status.READY;

System.out.println(status == Status.READY);
System.out.println(status == Status.COMPLETED);
```

### 실행 결과

```text
true
false
```

### 8-2. equals() 메서드

```java
Status status = Status.READY;

System.out.println(status.equals(Status.READY));
System.out.println(status.equals(Status.COMPLETED));
```

### 실행 결과

```text
true
false
```

### 8-3. ==와 equals()의 차이

| 구분 | == | equals() |
|---|---|---|
| 비교 방식 | 참조값 비교 | Enum에서는 객체 동일성 비교 |
| 동일한 Enum 상수 비교 | true | true |
| null인 변수에서 사용 | 가능 | NullPointerException 발생 가능 |
| 다른 Enum 타입 비교 | 직접 비교 시 컴파일 오류 | 호출 가능하지만 false |
| 권장 방식 | 권장 | 사용 가능 |

### null 비교

```java
Status status = null;

System.out.println(status == Status.READY);
```

### 실행 결과

```text
false
```

하지만 다음과 같이 사용하면 예외가 발생한다.

```java
Status status = null;

status.equals(Status.READY);
```

### 실행 결과

```text
NullPointerException
```

다음과 같이 상수를 기준으로 equals()를 호출하면 null에도 안전하다.

```java
Status.READY.equals(status);
```

Enum은 동일한 상수가 동일한 인스턴스를 참조하므로 일반적으로 == 연산자를 사용하여 비교한다.

---

## 9. Enum 주요 메서드

| 메서드 | 반환 자료형 | 설명 |
|---|---|---|
| name() | String | 선언된 Enum 상수 이름 반환 |
| toString() | String | Enum 상수의 문자열 표현 반환 |
| ordinal() | int | Enum 상수의 선언 순서 반환 |
| values() | Enum 배열 | 정의된 모든 Enum 상수 반환 |
| valueOf(String) | 해당 Enum 타입 | 문자열을 Enum 상수로 변환 |
| equals(Object) | boolean | 동일한 Enum 상수인지 비교 |
| compareTo(Enum) | int | Enum 상수의 선언 순서 비교 |
| getDeclaringClass() | Class | 해당 상수를 선언한 Enum 클래스 반환 |

values()와 valueOf(String)는 컴파일러가 각 enum 타입에 제공하는 static 메서드이다.

name(), ordinal(), equals(), compareTo() 등은 java.lang.Enum에서 제공하는 메서드이다.

---

## 10. name() 메서드

=> Enum 상수의 선언된 이름을 String 자료형으로 반환하는 메서드이다.

### 기본 문법

```java
enum변수.name();
```

### EX :

```java
Status status = Status.READY;

String name = status.name();

System.out.println(name);
```

### 실행 결과

```text
READY
```

### 변환 구조

```text
Status.READY
      │
      │ name()
      ↓
   "READY"
   String
```

Enum 값을 문자열로 변환해야 할 때 사용할 수 있다.

### 주요 사용 상황

- 데이터베이스에 상태값 저장
- XML 또는 JSON 데이터 생성
- 로그 출력
- 외부 시스템에 문자열 전달

단, name()을 외부 저장값으로 사용하면 Enum 상수 이름을 변경할 때 기존 데이터와의 호환성을 고려해야 한다.

---

## 11. toString() 메서드

=> Enum 상수의 문자열 표현을 반환하는 메서드이다.

기본적으로 name()과 동일한 문자열을 반환하지만, 오버라이딩하여 반환값을 변경할 수 있다.

### EX :

```java
Status status = Status.READY;

System.out.println(status.toString());
System.out.println(status.name());
```

### 실행 결과

```text
READY
READY
```

### name()과 toString()의 차이

| 구분 | name() | toString() |
|---|---|---|
| 반환 자료형 | String | String |
| 기본 반환값 | 선언된 상수 이름 | 선언된 상수 이름 |
| 오버라이딩 | 불가능 | 가능 |
| 주요 목적 | 정확한 상수 이름 조회 | 사용자에게 보여줄 문자열 표현 |

### toString() 오버라이딩

```java
enum Status {

    READY,
    COMPLETED;

    @Override
    public String toString() {

        if (this == READY) {
            return "대기";
        }

        return "완료";
    }
}
```

```java
Status status = Status.READY;

System.out.println(status.name());
System.out.println(status.toString());
System.out.println(status);
```

### 실행 결과

```text
READY
대기
대기
```

name()은 항상 선언된 상수 이름을 반환한다.

toString()은 오버라이딩된 문자열 표현을 반환한다.

---

## 12. ordinal() 메서드

=> Enum 상수가 선언된 순서를 int 자료형으로 반환하는 메서드이다.

인덱스는 0부터 시작한다.

### EX :

```java
enum Status {

    READY,
    PROCESSING,
    COMPLETED,
    FAILED
}
```

```java
System.out.println(Status.READY.ordinal());
System.out.println(Status.PROCESSING.ordinal());
System.out.println(Status.COMPLETED.ordinal());
System.out.println(Status.FAILED.ordinal());
```

### 실행 결과

```text
0
1
2
3
```

### 선언 순서

| Enum 상수 | ordinal() |
|---|---:|
| READY | 0 |
| PROCESSING | 1 |
| COMPLETED | 2 |
| FAILED | 3 |

### 주의 사항

ordinal()은 Enum 상수의 선언 순서가 변경되면 반환값도 변경된다.

기존 선언

```java
enum Status {

    READY,
    PROCESSING,
    COMPLETED
}
```

변경된 선언

```java
enum Status {

    READY,
    WAITING,
    PROCESSING,
    COMPLETED
}
```

| Enum 상수 | 변경 전 | 변경 후 |
|---|---:|---:|
| READY | 0 | 0 |
| WAITING | 없음 | 1 |
| PROCESSING | 1 | 2 |
| COMPLETED | 2 | 3 |

따라서 ordinal()을 데이터베이스의 상태 코드나 외부 시스템의 고정 코드로 사용하는 것은 권장하지 않는다.

고정된 코드가 필요하다면 별도의 필드를 정의하는 것이 좋다.

---

## 13. values() 메서드

=> 해당 Enum에 정의된 모든 상수를 배열로 반환하는 static 메서드이다.

상수가 선언된 순서대로 반환한다.

### 기본 문법

```java
Enum이름.values();
```

### EX :

```java
Status[] statuses = Status.values();

for (Status status : statuses) {

    System.out.println(status);
}
```

### 실행 결과

```text
READY
PROCESSING
COMPLETED
FAILED
```

### 배열 구조

```text
Status.values()
      │
      ↓
Status[] 배열

[0] READY
[1] PROCESSING
[2] COMPLETED
[3] FAILED
```

### Enum 상수 개수 확인

```java
System.out.println(Status.values().length);
```

### 실행 결과

```text
4
```

### 배열 인덱스로 접근

```java
Status status = Status.values()[1];

System.out.println(status);
```

### 실행 결과

```text
PROCESSING
```

배열 인덱스 역시 선언 순서에 의존하므로 고정된 상태 코드처럼 사용하는 것은 권장하지 않는다.

### 주요 사용 상황

- 모든 상태값 조회
- 반복문을 통한 상수 검색
- 선택 목록 생성
- 사용자 권한 목록 생성
- Enum에 정의된 데이터 조회

---

## 14. valueOf() 메서드

=> 문자열을 해당 Enum 상수로 변환하는 static 메서드이다.

### 기본 문법

```java
Enum이름.valueOf("상수이름");
```

### EX :

```java
String value = "READY";

Status status = Status.valueOf(value);

System.out.println(status);
System.out.println(status == Status.READY);
```

### 실행 결과

```text
READY
true
```

### 변환 구조

```text
   "READY"
    String
      │
      │ Status.valueOf()
      ↓
 Status.READY
    Status
```

### 주의 사항

valueOf()는 선언된 상수 이름과 정확하게 일치해야 한다.

대소문자를 구분하며 앞뒤 공백도 허용하지 않는다.

| 입력값 | 실행 결과 |
|---|---|
| "READY" | Status.READY |
| "COMPLETED" | Status.COMPLETED |
| "ready" | IllegalArgumentException |
| " READY " | IllegalArgumentException |
| "ABC" | IllegalArgumentException |
| "" | IllegalArgumentException |
| null | NullPointerException |

### 대소문자와 공백을 처리하는 방법

```java
import java.util.Locale;
```

```java
String value = " ready ";

Status status = Status.valueOf(
    value.trim().toUpperCase(Locale.ROOT)
);

System.out.println(status);
```

### 실행 결과

```text
READY
```

### 실행 순서

```text
" ready "
    │
    │ trim()
    ↓
"ready"
    │
    │ toUpperCase(Locale.ROOT)
    ↓
"READY"
    │
    │ Status.valueOf()
    ↓
Status.READY
```

단, 입력값이 null이거나 존재하지 않는 상수 이름이면 여전히 예외가 발생할 수 있다.

---

## 15. valueOf() 예외 처리

외부에서 전달받은 문자열은 항상 올바른 값이라는 보장이 없다.

따라서 Enum으로 변환할 때 입력값을 검증하거나 예외 처리를 해야 한다.

### EX :

```java
String value = "ABC";

try {

    Status status = Status.valueOf(value);

    System.out.println(status);

} catch (IllegalArgumentException e) {

    System.out.println("존재하지 않는 상태값입니다.");
}
```

### 실행 결과

```text
존재하지 않는 상태값입니다.
```

### null까지 확인하는 방법

```java
String value = null;

if (value == null) {

    System.out.println("상태값이 없습니다.");

} else {

    try {

        Status status = Status.valueOf(value);

        System.out.println(status);

    } catch (IllegalArgumentException e) {

        System.out.println("잘못된 상태값입니다.");
    }
}
```

### 주의 사항

잘못된 입력값을 무조건 기본 상태로 변경하면 데이터 오류를 발견하지 못할 수 있다.

잘못된 값을 거부할 것인지, 기본값을 사용할 것인지는 프로그램의 업무 규칙에 따라 결정해야 한다.

---

## 16. name()과 valueOf()의 관계

name()과 valueOf()는 Enum과 String 사이의 변환에 사용한다.

```text
Status.READY
     │
     │ name()
     ↓
  "READY"
     │
     │ Status.valueOf()
     ↓
Status.READY
```

### EX :

```java
Status status1 = Status.READY;

String value = status1.name();

Status status2 = Status.valueOf(value);

System.out.println(value);
System.out.println(status2);
System.out.println(status1 == status2);
```

### 실행 결과

```text
READY
READY
true
```

### 비교

| 메서드 | 변환 방향 |
|---|---|
| name() | Enum → String |
| toString() | Enum → String 표현 |
| valueOf() | String → Enum |

valueOf()는 name()에 해당하는 상수 이름을 기준으로 검색한다.

오버라이딩된 toString()의 반환값이나 별도로 정의한 상태 코드를 기준으로 검색하지 않는다.

---

## 17. compareTo() 메서드

=> Enum 상수의 선언 순서를 비교하는 메서드이다.

### EX :

```java
System.out.println(
    Status.READY.compareTo(Status.PROCESSING)
);

System.out.println(
    Status.READY.compareTo(Status.READY)
);

System.out.println(
    Status.COMPLETED.compareTo(Status.READY)
);
```

### 실행 결과

```text
-1
0
2
```

### 반환값

| 반환값 | 의미 |
|---|---|
| 음수 | 비교 대상보다 앞에 선언됨 |
| 0 | 동일한 Enum 상수 |
| 양수 | 비교 대상보다 뒤에 선언됨 |

compareTo()는 업무상 우선순위가 아닌 Enum 상수의 선언 순서를 기준으로 비교한다.

업무상 우선순위가 필요하다면 별도의 priority 필드를 정의하는 것이 좋다.

---

## 18. Enum과 if문

Enum은 조건문에서 사용할 수 있다.

### EX :

```java
Status status = Status.PROCESSING;

if (status == Status.READY) {

    System.out.println("작업 대기");

} else if (status == Status.PROCESSING) {

    System.out.println("작업 진행 중");

} else if (status == Status.COMPLETED) {

    System.out.println("작업 완료");

} else if (status == Status.FAILED) {

    System.out.println("작업 실패");

} else {

    System.out.println("상태값 없음");
}
```

### 실행 결과

```text
작업 진행 중
```

---

## 19. Enum과 switch문

Enum은 정해진 상수들을 기준으로 분기 처리할 수 있기 때문에 switch문과 함께 자주 사용한다.

### 기본 switch문

```java
Status status = Status.PROCESSING;

switch (status) {

    case READY:
        System.out.println("작업 대기");
        break;

    case PROCESSING:
        System.out.println("작업 진행 중");
        break;

    case COMPLETED:
        System.out.println("작업 완료");
        break;

    case FAILED:
        System.out.println("작업 실패");
        break;
}
```

### 실행 결과

```text
작업 진행 중
```

일반적인 Enum switch문에서는 case에 Enum 클래스 이름을 생략하고 상수 이름만 작성한다.

```java
case READY:
```

### Java 14 이상의 switch 표현식

```java
Status status = Status.COMPLETED;

String message = switch (status) {

    case READY -> "작업 대기";
    case PROCESSING -> "작업 진행 중";
    case COMPLETED -> "작업 완료";
    case FAILED -> "작업 실패";
};

System.out.println(message);
```

### 실행 결과

```text
작업 완료
```

switch 표현식은 결과값을 반환할 수 있으며, 화살표(->) 방식은 break를 작성할 필요가 없다.

모든 Enum 상수를 처리하면 위와 같은 switch 표현식에서 default를 생략할 수 있다.

### 주의 사항

일반적인 Enum switch문에 null을 전달하면 NullPointerException이 발생한다.

Java 21 이상에서는 case null을 명시하여 처리할 수도 있다.

---

## 20. Enum의 필드

Enum은 일반 클래스처럼 필드를 선언할 수 있다.

각 Enum 상수에 별도의 코드, 이름, 설명 등의 데이터를 저장할 수 있다.

### EX :

```java
public enum Status {

    READY("대기"),
    PROCESSING("진행 중"),
    COMPLETED("완료"),
    FAILED("실패");

    private final String description;

    Status(String description) {

        this.description = description;
    }

    public String getDescription() {

        return description;
    }
}
```

### 사용 방법

```java
Status status = Status.PROCESSING;

System.out.println(status.name());
System.out.println(status.getDescription());
```

### 실행 결과

```text
PROCESSING
진행 중
```

### 각 Enum 상수의 데이터 구조

```text
Status
 │
 ├─ READY
 │    └─ description = "대기"
 │
 ├─ PROCESSING
 │    └─ description = "진행 중"
 │
 ├─ COMPLETED
 │    └─ description = "완료"
 │
 └─ FAILED
      └─ description = "실패"
```

### 코드 구성

| 코드 | 설명 |
|---|---|
| READY("대기") | 생성자에 "대기" 전달 |
| private final String description | 상수별 설명을 저장하는 필드 |
| Status(String description) | Enum 생성자 |
| this.description | 현재 Enum 인스턴스의 필드 |
| getDescription() | 설명을 반환하는 메서드 |

---

## 21. Enum의 생성자

Enum은 생성자를 가질 수 있다.

각 Enum 상수를 초기화할 때 생성자가 호출된다.

### EX :

```java
enum Status {

    READY("대기"),
    COMPLETED("완료");

    private final String description;

    Status(String description) {

        this.description = description;
    }
}
```

### 생성 과정

```text
READY("대기")
     │
     ↓
Status("대기")
     │
     ↓
this.description = "대기"


COMPLETED("완료")
     │
     ↓
Status("완료")
     │
     ↓
this.description = "완료"
```

### 생성자의 특징

- Enum 생성자는 외부에서 직접 호출할 수 없다.
- 접근 제어자를 생략하면 private으로 처리된다.
- private 생성자를 명시적으로 작성할 수 있다.
- public 또는 protected 생성자는 선언할 수 없다.
- 생성자 오버로딩이 가능하다.
- Enum 상수 초기화 과정에서 호출된다.

### 가능한 생성자 선언

```java
Status(String description) {

    this.description = description;
}
```

```java
private Status(String description) {

    this.description = description;
}
```

### 불가능한 생성자 선언

```java
public Status(String description) {
}
```

```java
protected Status(String description) {
}
```

위 두 생성자는 컴파일 오류가 발생한다.

---

## 22. Enum의 세미콜론(;)

Enum 상수만 선언할 경우 마지막 세미콜론은 생략할 수 있다.

```java
enum Status {

    READY,
    COMPLETED
}
```

하지만 상수 선언 이후 필드, 생성자, 메서드 등을 작성하는 경우에는 상수 목록의 끝에 세미콜론을 작성해야 한다.

```java
enum Status {

    READY("대기"),
    COMPLETED("완료");

    private final String description;

    Status(String description) {

        this.description = description;
    }
}
```

### 구분

| 기호 | 설명 |
|---|---|
| , | Enum 상수 구분 |
| ; | Enum 상수 목록의 종료 |

---

## 23. Enum에 여러 개의 필드 정의

Enum 상수마다 여러 개의 데이터를 저장할 수 있다.

### EX :

```java
public enum OrderStatus {

    READY("R", "대기"),
    PROCESSING("P", "진행 중"),
    COMPLETED("C", "완료"),
    CANCELLED("X", "취소");

    private final String code;
    private final String description;

    OrderStatus(String code, String description) {

        this.code = code;
        this.description = description;
    }

    public String getCode() {

        return code;
    }

    public String getDescription() {

        return description;
    }
}
```

### 사용 방법

```java
OrderStatus status = OrderStatus.COMPLETED;

System.out.println(status.name());
System.out.println(status.getCode());
System.out.println(status.getDescription());
```

### 실행 결과

```text
COMPLETED
C
완료
```

### 데이터 구조

| Enum 상수 | code | description |
|---|---|---|
| READY | R | 대기 |
| PROCESSING | P | 진행 중 |
| COMPLETED | C | 완료 |
| CANCELLED | X | 취소 |

### 장점

- 프로그램 내부에서 사용할 상수 이름을 정의할 수 있다.
- 데이터베이스에 저장할 코드를 별도로 정의할 수 있다.
- 사용자에게 보여줄 설명을 별도로 관리할 수 있다.
- 상태와 관련된 데이터를 하나의 Enum에서 관리할 수 있다.

---

## 24. Enum의 메서드

Enum은 데이터를 저장하는 것뿐만 아니라 관련된 기능도 정의할 수 있다.

### EX :

```java
public enum OrderStatus {

    READY,
    PROCESSING,
    COMPLETED,
    CANCELLED;

    public boolean isCompleted() {

        return this == COMPLETED;
    }

    public boolean isFinished() {

        return this == COMPLETED
            || this == CANCELLED;
    }

    public boolean canCancel() {

        return this == READY
            || this == PROCESSING;
    }
}
```

### 사용 방법

```java
OrderStatus status = OrderStatus.COMPLETED;

System.out.println(status.isCompleted());
System.out.println(status.isFinished());
System.out.println(status.canCancel());
```

### 실행 결과

```text
true
true
false
```

### 메서드별 역할

| 메서드 | 설명 |
|---|---|
| isCompleted() | 완료 상태인지 확인 |
| isFinished() | 종료 상태인지 확인 |
| canCancel() | 취소 가능한 상태인지 확인 |

위 예제의 취소 가능 여부는 설명을 위한 업무 규칙이다.

### Enum 내부에 메서드를 정의하는 이유

상태와 관련된 판단 로직을 Enum 내부에서 관리할 수 있다.

### 외부에서 직접 판단하는 방식

```java
if (status == OrderStatus.READY
        || status == OrderStatus.PROCESSING) {

    System.out.println("취소 가능");
}
```

### Enum 메서드를 사용하는 방식

```java
if (status.canCancel()) {

    System.out.println("취소 가능");
}
```

취소 조건이 변경되더라도 Enum 내부의 canCancel() 메서드를 수정하면 된다.

단, 상태 자체가 아닌 복잡한 외부 업무 규칙까지 모두 Enum에 작성하는 것은 적절하지 않을 수 있다.

---

## 25. Enum의 static 메서드

Enum은 static 메서드를 직접 정의할 수 있다.

별도로 정의한 상태 코드나 설명을 기준으로 Enum 상수를 검색할 때 사용할 수 있다.

### EX :

```java
public enum OrderStatus {

    READY("R", "대기"),
    PROCESSING("P", "진행 중"),
    COMPLETED("C", "완료"),
    CANCELLED("X", "취소");

    private final String code;
    private final String description;

    OrderStatus(String code, String description) {

        this.code = code;
        this.description = description;
    }

    public String getCode() {

        return code;
    }

    public String getDescription() {

        return description;
    }

    public static OrderStatus fromCode(String code) {

        for (OrderStatus status : values()) {

            if (status.code.equals(code)) {

                return status;
            }
        }

        throw new IllegalArgumentException(
            "존재하지 않는 상태 코드 : " + code
        );
    }
}
```

### 사용 방법

```java
OrderStatus status = OrderStatus.fromCode("C");

System.out.println(status.name());
System.out.println(status.getDescription());
```

### 실행 결과

```text
COMPLETED
완료
```

### 실행 과정

```text
fromCode("C")
     │
     ↓
values()로 모든 상수 조회
     │
     ├─ READY.code = "R"       → 불일치
     ├─ PROCESSING.code = "P"  → 불일치
     ├─ COMPLETED.code = "C"   → 일치
     │
     ↓
OrderStatus.COMPLETED 반환
```

### valueOf()와 fromCode()의 차이

| 구분 | valueOf() | fromCode() |
|---|---|---|
| 제공 방식 | 컴파일러가 제공 | 개발자가 직접 구현 |
| 검색 기준 | Enum 상수 이름 | 별도로 정의한 code |
| 입력 예시 | "COMPLETED" | "C" |
| 반환값 | OrderStatus.COMPLETED | OrderStatus.COMPLETED |

```java
OrderStatus.valueOf("COMPLETED"); // 정상
OrderStatus.valueOf("C");         // 예외 발생

OrderStatus.fromCode("C");        // 정상
```

fromCode()는 Java에서 기본으로 제공하는 메서드가 아니다.

개발자가 필요한 검색 조건에 맞게 직접 구현한 메서드이다.

---

## 26. Enum과 Map을 활용한 검색

values()를 이용하여 검색하면 모든 Enum 상수를 순차적으로 확인해야 한다.

Enum 상수가 많거나 반복적인 검색이 필요한 경우 Map을 활용할 수 있다.

### EX :

```java
import java.util.HashMap;
import java.util.Map;

public enum OrderStatus {

    READY("R"),
    PROCESSING("P"),
    COMPLETED("C"),
    CANCELLED("X");

    private final String code;

    private static final Map<String, OrderStatus> CODE_MAP =
        new HashMap<>();

    static {

        for (OrderStatus status : values()) {

            CODE_MAP.put(status.code, status);
        }
    }

    OrderStatus(String code) {

        this.code = code;
    }

    public String getCode() {

        return code;
    }

    public static OrderStatus fromCode(String code) {

        OrderStatus status = CODE_MAP.get(code);

        if (status == null) {

            throw new IllegalArgumentException(
                "잘못된 상태 코드 : " + code
            );
        }

        return status;
    }
}
```

### Map 내부 구조

```text
CODE_MAP

Key       Value
---------------------------
"R"  →    OrderStatus.READY
"P"  →    OrderStatus.PROCESSING
"C"  →    OrderStatus.COMPLETED
"X"  →    OrderStatus.CANCELLED
```

### 사용 방법

```java
OrderStatus status = OrderStatus.fromCode("P");

System.out.println(status);
```

### 실행 결과

```text
PROCESSING
```

### 검색 방식 비교

| 구분 | values() + 반복문 | HashMap |
|---|---|---|
| 검색 방식 | 순차 검색 | Key를 이용한 검색 |
| 시간 복잡도 | O(N) | 평균 O(1) |
| 추가 메모리 | 적음 | Map 저장 공간 필요 |
| 구현 난이도 | 간단 | 상대적으로 복잡 |
| 적합한 상황 | 상수 개수가 적은 경우 | 상수가 많고 검색이 빈번한 경우 |

Enum 상수가 적다면 단순한 반복문으로도 충분하다.

Map 방식에서는 코드가 중복되지 않도록 관리해야 하며, 위 예제는 각 코드가 고유하다는 가정이다.

---

## 27. Enum과 인터페이스

Enum은 다른 클래스를 상속할 수 없지만 인터페이스를 구현할 수 있다.

### 인터페이스

```java
interface Describable {

    String getDescription();
}
```

### Enum 구현

```java
enum Status implements Describable {

    READY("대기"),
    COMPLETED("완료");

    private final String description;

    Status(String description) {

        this.description = description;
    }

    @Override
    public String getDescription() {

        return description;
    }
}
```

### 사용 방법

```java
Describable status = Status.READY;

System.out.println(status.getDescription());
```

### 실행 결과

```text
대기
```

Enum도 인터페이스를 통해 다형성을 활용할 수 있다.

---

## 28. Enum 상수별 메서드 구현

Enum 상수마다 서로 다른 동작을 정의할 수 있다.

추상 메서드를 선언하고 각 Enum 상수에서 해당 메서드를 구현하는 방식이다.

### EX :

```java
public enum Operation {

    ADD {

        @Override
        public int calculate(int a, int b) {

            return a + b;
        }
    },

    SUBTRACT {

        @Override
        public int calculate(int a, int b) {

            return a - b;
        }
    },

    MULTIPLY {

        @Override
        public int calculate(int a, int b) {

            return a * b;
        }
    };

    public abstract int calculate(int a, int b);
}
```

### 사용 방법

```java
System.out.println(
    Operation.ADD.calculate(10, 5)
);

System.out.println(
    Operation.SUBTRACT.calculate(10, 5)
);

System.out.println(
    Operation.MULTIPLY.calculate(10, 5)
);
```

### 실행 결과

```text
15
5
50
```

### 실행 구조

```text
Operation
    │
    ├─ ADD
    │    └─ calculate() → 덧셈
    │
    ├─ SUBTRACT
    │    └─ calculate() → 뺄셈
    │
    └─ MULTIPLY
         └─ calculate() → 곱셈
```

동일한 calculate() 메서드를 호출하더라도 실제 Enum 상수에 따라 서로 다른 동작을 수행한다.

객체지향 프로그래밍의 다형성을 활용한 방식이다.

---

## 29. EnumSet

=> Enum 상수만을 저장하기 위해 만들어진 Set 구현체이다.

java.util.EnumSet에서 제공한다.

Enum 상수를 효율적으로 관리할 수 있도록 설계되었다.

### EX :

```java
import java.util.EnumSet;
```

```java
EnumSet<Status> statuses = EnumSet.of(
    Status.READY,
    Status.PROCESSING
);

System.out.println(statuses);
System.out.println(statuses.contains(Status.READY));
System.out.println(statuses.contains(Status.FAILED));
```

### 실행 결과

```text
[READY, PROCESSING]
true
false
```

### 주요 메서드

| 메서드 | 설명 |
|---|---|
| EnumSet.of() | 지정된 Enum 상수로 Set 생성 |
| EnumSet.allOf() | 모든 Enum 상수를 포함하는 Set 생성 |
| EnumSet.noneOf() | 비어 있는 EnumSet 생성 |
| EnumSet.range() | 선언 순서 기준 범위의 상수 포함 |
| EnumSet.complementOf() | 기존 EnumSet에 포함되지 않은 상수 반환 |
| add() | Enum 상수 추가 |
| remove() | Enum 상수 제거 |
| contains() | 특정 Enum 상수 포함 여부 확인 |
| size() | 저장된 상수 개수 반환 |

### 모든 상수 포함

```java
EnumSet<Status> statuses =
    EnumSet.allOf(Status.class);
```

### 빈 EnumSet 생성

```java
EnumSet<Status> statuses =
    EnumSet.noneOf(Status.class);
```

### 특징

- 동일한 Enum 타입의 상수만 저장할 수 있다.
- 중복된 상수를 저장하지 않는다.
- null을 저장할 수 없다.
- Enum 상수의 선언 순서대로 반복한다.
- 내부적으로 비트 벡터를 활용하여 효율적으로 동작한다.

### 주요 사용 상황

- 여러 사용자 권한 관리
- 허용 가능한 상태 목록 관리
- 특정 요일 목록 관리
- 선택 가능한 기능 관리

---

## 30. EnumMap

=> Enum 상수를 Key로 사용하기 위해 만들어진 Map 구현체이다.

java.util.EnumMap에서 제공한다.

### EX :

```java
import java.util.EnumMap;
import java.util.Map;
```

```java
Map<Status, String> statusMap =
    new EnumMap<>(Status.class);

statusMap.put(Status.READY, "작업 대기");
statusMap.put(Status.PROCESSING, "작업 진행 중");
statusMap.put(Status.COMPLETED, "작업 완료");
statusMap.put(Status.FAILED, "작업 실패");

System.out.println(
    statusMap.get(Status.COMPLETED)
);
```

### 실행 결과

```text
작업 완료
```

### Map 내부 구조

```text
Key                  Value
--------------------------------------
Status.READY       → "작업 대기"
Status.PROCESSING  → "작업 진행 중"
Status.COMPLETED   → "작업 완료"
Status.FAILED      → "작업 실패"
```

### 특징

- Key는 지정된 Enum 타입이어야 한다.
- Value는 일반적인 자료형을 사용할 수 있다.
- null Key를 저장할 수 없다.
- null Value는 저장할 수 있다.
- Key의 선언 순서대로 반복한다.
- 내부적으로 배열을 기반으로 효율적으로 동작한다.

### EnumSet과 EnumMap 비교

| 구분 | EnumSet | EnumMap |
|---|---|---|
| 자료구조 | Set | Map |
| 저장 형태 | Enum 상수 | Enum Key와 Value |
| 중복 | 상수 중복 불가 | Key 중복 불가 |
| 주요 목적 | Enum 상수 집합 관리 | Enum별 데이터 관리 |

---

## 31. Enum과 데이터베이스

Java의 Enum은 데이터베이스에 저장된 상태값을 프로그램 내부에서 관리할 때 활용할 수 있다.

### 데이터베이스 예시

| ORDER_ID | STATUS |
|---:|---|
| 1 | R |
| 2 | P |
| 3 | C |
| 4 | X |

### Enum 정의

```java
public enum OrderStatus {

    READY("R"),
    PROCESSING("P"),
    COMPLETED("C"),
    CANCELLED("X");

    private final String code;

    OrderStatus(String code) {

        this.code = code;
    }

    public String getCode() {

        return code;
    }

    public static OrderStatus fromCode(String code) {

        for (OrderStatus status : values()) {

            if (status.code.equals(code)) {

                return status;
            }
        }

        throw new IllegalArgumentException(
            "잘못된 상태 코드 : " + code
        );
    }
}
```

### JDBC 조회 시 변환

```java
String statusCode = rs.getString("STATUS");

OrderStatus status =
    OrderStatus.fromCode(statusCode);
```

### 조회 과정

```text
Database
STATUS = 'C'
      │
      │ ResultSet.getString()
      ↓
String "C"
      │
      │ OrderStatus.fromCode()
      ↓
OrderStatus.COMPLETED
```

### JDBC 저장 시 변환

```java
OrderStatus status = OrderStatus.COMPLETED;

pstmt.setString(1, status.getCode());
```

### 저장 과정

```text
OrderStatus.COMPLETED
      │
      │ getCode()
      ↓
String "C"
      │
      │ PreparedStatement.setString()
      ↓
Database
STATUS = 'C'
```

위 예제는 ResultSet과 PreparedStatement가 준비되어 있다는 가정이다.

### 데이터베이스 저장 방식 비교

| 저장 방식 | 예시 | 특징 |
|---|---|---|
| name() | COMPLETED | 이해하기 쉽지만 상수 이름 변경에 영향 |
| ordinal() | 2 | 선언 순서 변경에 영향 |
| 별도 code | C | 상수 이름과 저장 코드를 독립적으로 관리 가능 |

일반적으로 ordinal()보다는 name() 또는 별도로 정의한 고정 코드를 사용하는 것이 좋다.

고정 코드 역시 기존 데이터와의 호환성을 고려하여 관리해야 한다.

또한 Java에서 Enum을 사용하더라도 데이터베이스에 잘못된 값이 직접 저장되는 것을 막을 수는 없다.

필요한 경우 데이터베이스에서도 CHECK 제약조건이나 코드 테이블 등을 사용하여 유효한 값을 제한해야 한다.

---

## 32. Enum과 객체의 필드

일반 클래스의 필드 자료형으로 Enum을 사용할 수 있다.

### EX :

```java
public class Order {

    private int orderId;
    private OrderStatus status;

    public Order(int orderId, OrderStatus status) {

        this.orderId = orderId;
        this.status = status;
    }

    public int getOrderId() {

        return orderId;
    }

    public OrderStatus getStatus() {

        return status;
    }

    public void setStatus(OrderStatus status) {

        this.status = status;
    }
}
```

### 객체 생성 및 사용

```java
Order order = new Order(
    1,
    OrderStatus.READY
);

order.setStatus(OrderStatus.COMPLETED);

System.out.println(order.getOrderId());
System.out.println(order.getStatus());
```

### 실행 결과

```text
1
COMPLETED
```

### 객체 구조

```text
Order 객체
 ├─ orderId = 1
 └─ status ──────→ OrderStatus.COMPLETED
```

### 잘못된 값 대입

```java
order.setStatus("ABC"); // 컴파일 오류
```

메서드의 매개변수 자료형이 OrderStatus이므로 정의되지 않은 문자열을 직접 전달할 수 없다.

단, null 대입이나 업무상 허용되지 않는 상태 변경까지 자동으로 방지하는 것은 아니다.

필요한 경우 별도의 검증 로직을 작성해야 한다.

---

## 33. Enum과 null

Enum은 참조 자료형이므로 null을 저장할 수 있다.

```java
Status status = null;
```

위 코드는 컴파일 오류가 발생하지 않는다.

### 메서드 호출 시 주의 사항

```java
status.name();
status.ordinal();
status.toString();
```

status가 null이면 NullPointerException이 발생한다.

### null 확인

```java
if (status != null) {

    System.out.println(status.name());
}
```

### null 대입을 방지하는 방법

```java
import java.util.Objects;
```

```java
public void setStatus(Status status) {

    this.status = Objects.requireNonNull(
        status,
        "상태값은 null일 수 없습니다."
    );
}
```

Objects.requireNonNull()은 전달받은 값이 null이면 NullPointerException을 발생시킨다.

Enum을 사용한다고 해서 null까지 자동으로 방지되는 것은 아니다.

---

## 34. Enum 필드에 final을 사용하는 이유

Enum 상수는 일반적으로 프로그램 전체에서 공유되는 고정된 값으로 사용한다.

따라서 각 상수가 가지고 있는 데이터도 변경되지 않도록 설계하는 것이 좋다.

### 권장 방식

```java
enum Status {

    READY("대기"),
    COMPLETED("완료");

    private final String description;

    Status(String description) {

        this.description = description;
    }

    public String getDescription() {

        return description;
    }
}
```

### 권장하지 않는 방식

```java
enum Status {

    READY("대기"),
    COMPLETED("완료");

    private String description;

    Status(String description) {

        this.description = description;
    }

    public void setDescription(String description) {

        this.description = description;
    }
}
```

Enum 상수 자체는 public static final이지만, Enum 내부의 필드까지 자동으로 final이 되는 것은 아니다.

변경 가능한 필드를 정의하면 동일한 Enum 상수를 참조하는 다른 코드에도 영향을 줄 수 있다.

### EX :

```java
Status status1 = Status.READY;
Status status2 = Status.READY;

status1.setDescription("변경된 상태");

System.out.println(status2.getDescription());
```

### 실행 결과

```text
변경된 상태
```

두 변수가 동일한 Enum 상수를 참조하기 때문이다.

위 실행 예제에서는 getDescription()도 정의되어 있다고 가정한다.

따라서 Enum의 데이터는 일반적으로 private final 필드와 Getter를 사용하여 관리한다.

단, final 참조 필드가 가리키는 객체 자체까지 항상 불변인 것은 아니다.

---

## 35. Enum과 일반 클래스의 차이

| 구분 | Enum | 일반 클래스 |
|---|---|---|
| 선언 키워드 | enum | class |
| 객체 생성 | 정의된 상수만 사용 | new로 생성 가능 |
| 인스턴스 개수 | 선언된 상수로 제한 | 필요에 따라 생성 |
| 필드 | 가능 | 가능 |
| 생성자 | 가능 | 가능 |
| public 생성자 | 불가능 | 가능 |
| 메서드 | 가능 | 가능 |
| static 메서드 | 가능 | 가능 |
| 클래스 상속 | 다른 클래스 상속 불가능 | 가능 |
| 인터페이스 구현 | 가능 | 가능 |
| 주요 목적 | 정해진 값과 관련 기능 관리 | 다양한 객체 생성 및 기능 구현 |

---

## 36. String, 상수, Enum 비교

| 구분 | String | static final 상수 | Enum |
|---|---|---|---|
| 정의된 값으로 제한 | 불가능 | 변수 타입에 따라 다름 | 가능 |
| 잘못된 값 대입 방지 | 불가능 | 제한적 | 가능 |
| 타입 안전성 | 상태값 범위는 보장하지 않음 | 제한적 | 높음 |
| 관련 값의 그룹 관리 | 어려움 | 가능 | 가능 |
| 모든 상수 조회 | 직접 구현 | 직접 구현 | values() |
| 문자열 변환 | 별도 변환 불필요 | 자료형에 따라 다름 | name(), valueOf() |
| 상수별 데이터 관리 | 별도 구조 필요 | 별도 구조 필요 | 필드 정의 가능 |
| 상수별 기능 정의 | 불가능 | 별도 구현 필요 | 가능 |

Enum은 서로 관련된 값의 종류가 정해져 있을 때 적합하다.

---

## 37. Enum을 사용하면 좋은 경우

| 사용 상황 | Enum 사용 여부 |
|---|---|
| 요일 | 적합 |
| 주문 상태 | 적합 |
| 결제 상태 | 적합 |
| 사용자 권한 종류 | 적합 |
| 작업 상태 | 적합 |
| 파일 처리 결과 | 적합 |
| 방향 | 적합 |
| 사용자 이름 | 부적합 |
| 상품 이름 | 일반적으로 부적합 |
| 사용자 ID | 부적합 |
| 관리자가 수시로 추가하는 코드 | 일반적으로 부적합 |

Enum은 프로그램에서 사용할 값의 종류가 미리 정해져 있고 변경 빈도가 낮은 경우에 적합하다.

사용자가 실행 중에 새로운 값을 추가해야 하거나 데이터베이스에서 동적으로 관리해야 하는 값은 일반 클래스나 코드 테이블 등을 고려하는 것이 좋다.

---

## 38. Enum 사용 시 주의 사항

- Enum 상수 이름은 일반적으로 대문자로 작성한다.
- Enum 객체는 new 키워드로 직접 생성할 수 없다.
- Enum 비교는 일반적으로 == 연산자를 사용한다.
- valueOf()는 대소문자를 구분한다.
- valueOf()는 선언된 상수 이름을 기준으로 검색한다.
- 잘못된 문자열을 valueOf()에 전달하면 예외가 발생한다.
- ordinal()을 고정된 상태 코드로 사용하지 않는 것이 좋다.
- 데이터베이스 저장용 코드는 별도 필드로 관리할 수 있다.
- Enum 내부의 필드는 일반적으로 private final로 선언한다.
- Enum 상수는 공유되는 인스턴스이므로 변경 가능한 상태를 주의해야 한다.
- Enum도 참조 자료형이므로 null을 저장할 수 있다.
- Enum은 실행 중에 새로운 상수를 추가할 수 없다.
- 상수 이름이나 저장 코드를 변경할 때 기존 데이터와의 호환성을 고려한다.

---

## 39. Enum 주요 메서드 최종 정리

| 메서드 | 사용 예시 | 결과 |
|---|---|---|
| name() | Status.READY.name() | "READY" |
| toString() | Status.READY.toString() | 기본값 "READY" |
| ordinal() | Status.READY.ordinal() | 0 |
| values() | Status.values() | Status[] |
| valueOf() | Status.valueOf("READY") | Status.READY |
| equals() | Status.READY.equals(Status.READY) | true |
| compareTo() | Status.READY.compareTo(Status.PROCESSING) | -1 |
| getDeclaringClass() | Status.READY.getDeclaringClass() | Status.class |

위 결과는 READY가 첫 번째, PROCESSING이 두 번째로 선언되어 있고 toString()을 오버라이딩하지 않았다는 가정이다.

### 직접 정의하는 메서드 예시

| 메서드 | 설명 |
|---|---|
| getCode() | 별도로 정의한 코드 반환 |
| getDescription() | 사용자에게 보여줄 설명 반환 |
| fromCode() | 코드를 기준으로 Enum 상수 검색 |
| isCompleted() | 완료 상태인지 확인 |
| isFinished() | 종료 상태인지 확인 |
| canCancel() | 취소 가능한 상태인지 확인 |

---

## 40. Enum 핵심 정리

Enum은 정해진 상수들을 하나의 자료형으로 관리하기 위한 특별한 클래스이다.

### 핵심 개념

- 정해진 값만 사용하도록 제한한다.
- 잘못된 상수 사용을 컴파일 시점에 확인할 수 있다.
- 각 Enum 상수는 해당 Enum 타입의 인스턴스이다.
- 필드, 생성자, 메서드를 가질 수 있다.
- 인터페이스를 구현할 수 있다.
- == 연산자를 사용하여 비교할 수 있다.
- 문자열과 Enum 사이의 변환이 가능하다.
- 상수별 코드와 설명을 관리할 수 있다.
- 상수와 관련된 판단 로직을 내부에 정의할 수 있다.

### 핵심 변환 구조

```text
              name()
Enum ──────────────────→ String

             valueOf()
Enum ←────────────────── String


             getCode()
Enum ──────────────────→ 상태 코드

             fromCode()
Enum ←────────────────── 상태 코드
```

Enum은 단순히 문자열 상수를 관리하는 것뿐만 아니라,
관련된 데이터와 기능을 하나의 타입으로 관리하고
프로그램의 타입 안전성과 유지보수성을 높이는 데 사용한다.
