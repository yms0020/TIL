
# StringBuilder

## 1. StringBuilder란?

=> 문자열을 효율적으로 추가, 수정, 삭제하기 위해 사용하는 클래스

Java의 `String`은 불변 객체(Immutable Object)이기 때문에 생성된 문자열의 내용을 변경할 수 없다.

반면 `StringBuilder`는 가변 객체(Mutable Object)이기 때문에 기존 객체의 문자열 내용을 변경할 수 있다.

### String 사용

```java
String str = "Hello";

str += " Java";
str += " World";
```

=> 문자열을 연결할 때 새로운 문자열 객체가 생성된다.

### StringBuilder 사용

```java
StringBuilder sb = new StringBuilder("Hello");

sb.append(" Java");
sb.append(" World");

System.out.println(sb.toString());
```

### 실행 결과

```text
Hello Java World
```

=> StringBuilder는 기존 객체의 내부 버퍼에 문자열을 추가한다. 따라서 문자열을 반복적으로 변경하거나 연결할 때 효율적이다.

---

## 2. StringBuilder 생성 방법

```java
// 빈 문자열로 생성
StringBuilder sb = new StringBuilder();

// 초기 문자열을 지정하여 생성
StringBuilder sb2 = new StringBuilder("Hello");

// 초기 버퍼 용량을 지정하여 생성
StringBuilder sb3 = new StringBuilder(100);
```

| 구분 | 설명 |
|---|---|
| `new StringBuilder()` | 빈 문자열로 생성 |
| `new StringBuilder("Hello")` | 초기 문자열을 지정하여 생성 |
| `new StringBuilder(100)` | 초기 버퍼 용량을 100으로 지정하여 생성 |

---

## 3. 실무에서 자주 사용하는 메서드

| 메서드 | 설명 |
|---|---|
| `append()` | 문자열 뒤에 값 추가 |
| `insert()` | 특정 위치에 값 삽입 |
| `delete()` | 특정 범위의 문자열 삭제 |
| `deleteCharAt()` | 특정 위치의 문자 삭제 |
| `replace()` | 특정 범위의 문자열 변경 |
| `reverse()` | 문자열 순서 뒤집기 |
| `length()` | 문자열 길이 반환 |
| `charAt()` | 특정 위치의 문자 반환 |
| `setCharAt()` | 특정 위치의 문자 변경 |
| `substring()` | 특정 범위의 문자열 반환 |
| `setLength()` | 문자열 길이 변경 |
| `toString()` | String 객체로 변환 |

---

## 4. 주요 메서드 사용 방법

### append() — 문자열 추가

```java
StringBuilder sb = new StringBuilder("Hello");

sb.append(" Java");

System.out.println(sb);
```

실행 결과:

```text
Hello Java
```

=> 기존 문자열의 뒤에 값을 추가한다.

### insert() — 문자열 삽입

```java
StringBuilder sb = new StringBuilder("Hello");

sb.insert(5, " Java");

System.out.println(sb);
```

실행 결과:

```text
Hello Java
```

=> 지정한 인덱스 위치에 문자열을 삽입한다.

### delete() — 문자열 삭제

```java
StringBuilder sb = new StringBuilder("Hello Java");

sb.delete(5, 10);

System.out.println(sb);
```

실행 결과:

```text
Hello
```

=> `delete(start, end)`는 시작 인덱스를 포함하고 종료 인덱스는 포함하지 않는다.

### replace() — 문자열 변경

```java
StringBuilder sb = new StringBuilder("Hello Java");

sb.replace(6, 10, "World");

System.out.println(sb);
```

실행 결과:

```text
Hello World
```

=> 지정한 범위의 문자열을 다른 문자열로 변경한다.

### toString() — String으로 변환

```java
StringBuilder sb = new StringBuilder("Hello");

String result = sb.toString();

System.out.println(result);
```

실행 결과:

```text
Hello
```

=> StringBuilder와 String은 서로 다른 자료형이므로 String으로 반환하거나 저장하려면 `toString()`을 사용한다.

### setLength() — 문자열 초기화

```java
StringBuilder sb = new StringBuilder("Hello");

sb.setLength(0);

System.out.println(sb);
```

실행 결과:

```text
(빈 줄 출력)
```

=> `setLength(0)`을 사용하면 기존 문자열 내용을 모두 제거한다.

StringBuilder 객체를 재사용할 때 활용할 수 있다.

---

## 5. StringBuilder가 필요한 이유

반복문에서 문자열을 계속 연결하는 상황을 예로 들어보자.

### String 사용

```java
String str = "";

for (int i = 0; i < 10000; i++) {
    str += i;
}
```

### StringBuilder 사용

```java
StringBuilder sb = new StringBuilder();

for (int i = 0; i < 10000; i++) {
    sb.append(i);
}

String result = sb.toString();
```

String은 반복적으로 연결할 때 새로운 문자열 객체가 생성되지만, StringBuilder는 내부 버퍼를 활용하기 때문에 불필요한 객체 생성과 문자열 복사를 줄일 수 있다.

따라서 문자열을 반복적으로 연결하거나 변경하는 작업에서는 StringBuilder가 효율적이다.

---

## 6. String, StringBuilder, StringBuffer 차이

| 구분 | String | StringBuilder | StringBuffer |
|---|---|---|---|
| 객체 특성 | 불변 | 가변 | 가변 |
| 문자열 내용 변경 | 불가능 | 가능 | 가능 |
| 반복적인 문자열 연결 | 비효율적 | 효율적 | 효율적 |
| 동기화 지원 | 불변 객체이므로 불필요 | 지원하지 않음 | 지원 |
| 스레드 안전성 | 안전 | 보장하지 않음 | 개별 메서드 수준에서 안전 |
| 주요 용도 | 일반 문자열 | 반복적인 문자열 변경 | 동기화가 필요한 문자열 변경 |

---

## 7. 실무에서 사용하는 경우

- 반복문에서 문자열을 연결할 때
- 동적 SQL 문자열을 생성할 때
- XML이나 HTML 문자열을 생성할 때
- 여러 데이터를 하나의 문자열로 조합할 때
- 로그 메시지나 텍스트 데이터를 생성할 때

### 주의할 점

SQL을 생성할 때 StringBuilder를 사용한다고 해서 SQL 인젝션이 방지되는 것은 아니다.

사용자 입력값은 PreparedStatement 등을 이용한 파라미터 바인딩으로 처리해야 한다.

---

## 8. 핵심 정리

- `String` : 문자열의 내용을 변경할 수 없는 불변 객체
- `StringBuilder` : 문자열의 내용을 변경할 수 있는 가변 객체
- `StringBuffer` : 동기화를 지원하는 가변 객체

일반적인 문자열 저장이나 간단한 문자열 연결에는 String을 사용하고, 반복적인 문자열 연결이나 변경 작업에는 StringBuilder를 사용하는 것이 좋다.

### 실무에서 우선적으로 익혀야 할 메서드

| 메서드 | 설명 |
|---|---|
| `append()` | 문자열 추가 |
| `toString()` | String으로 변환 |
| `length()` | 문자열 길이 확인 |
| `delete()` | 문자열 삭제 |
| `setLength(0)` | 문자열 초기화 |
