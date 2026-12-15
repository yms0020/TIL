# C# 프로퍼티 (Property)

## 1. 프로퍼티란?

프로퍼티(Property)는 클래스의 필드에 접근할 수 있도록 제공하는 멤버이다.

필드에 직접 접근하는 대신 `get`, `set`을 통해 값을 읽거나 변경할 수 있다.

- `get`: 필드의 값을 읽을 때 사용
- `set`: 필드의 값을 변경할 때 사용

**기본 구조**

```csharp
private string name;

public string Name
{
    get { return name; }
    set { name = value; }
}
```

- `private string name`: 실제 데이터를 저장하는 필드
- `public string Name`: 외부에서 접근할 수 있는 프로퍼티
- `get`: 필드의 값을 반환
- `set`: 전달받은 값을 `value`로 받아 필드에 저장

## 2. 프로퍼티 사용 방법

프로퍼티는 일반 변수처럼 값을 읽고 변경할 수 있다.

```csharp
Person person = new Person();

person.Name = "홍길동";       // set 실행
Console.WriteLine(person.Name); // get 실행
```

프로퍼티를 사용하면 외부에서 필드에 직접 접근하지 않고 값을 관리할 수 있다.

## 3. 자동 구현 프로퍼티 (Auto Property)

필드와 get, set을 별도로 작성하지 않고 간단하게 프로퍼티를 선언하는 방법이다.

```csharp
public string Name { get; set; }
public int Age { get; set; }
```

컴파일러가 내부적으로 값을 저장하는 숨겨진 필드를 생성한다.

**특징**
- 별도의 필드를 선언할 필요가 없다.
- get과 set을 통해 값을 읽고 변경할 수 있다.
- 별도의 검증이나 추가 로직이 필요하지 않을 때 사용한다.

## 4. 프로퍼티의 종류

### 4-1. 읽기 / 쓰기 프로퍼티

get과 set을 모두 사용하는 형태이다.

```csharp
public string Name { get; set; }
```

값을 읽거나 변경할 수 있다.

### 4-2. 읽기 전용 프로퍼티

get만 선언하여 외부에서 값을 변경하지 못하도록 한다.

```csharp
public string Name { get; }
```

- 외부에서 읽기만 가능하다.
- 일반적인 자동 구현 형태에서는 생성자에서 초기화할 수 있다.

```csharp
public class Person
{
    public string Name { get; }

    public Person(string name)
    {
        Name = name;
    }
}
```

### 4-3. 쓰기 전용 프로퍼티

set만 선언하는 형태이다.

```csharp
public string Password
{
    set { password = value; }
}
```

- 값을 설정할 수 있다.
- 값을 직접 읽을 수 없다.
- 실제 사용 빈도는 낮은 편이다.

### 4-4. 접근 제한자가 있는 프로퍼티

get과 set에 서로 다른 접근 제한자를 지정할 수 있다.

```csharp
public string Name { get; private set; }
```

- 외부에서는 값을 읽을 수 있다.
- 클래스 내부에서만 값을 변경할 수 있다.

주로 외부에서 임의로 값을 변경하지 못하도록 할 때 사용한다.

## 5. 프로퍼티에서 값 검증하기

일반적인 자동 구현 프로퍼티와 달리 get과 set 내부에 로직을 작성할 수 있다.

```csharp
private int age;

public int Age
{
    get { return age; }
    set
    {
        if (value < 0)
        {
            throw new ArgumentException("나이는 음수일 수 없습니다.");
        }

        age = value;
    }
}
```

- `value`: 프로퍼티에 전달된 새로운 값
- 조건문을 사용하여 잘못된 값이 저장되는 것을 방지할 수 있다.
- 조건에 맞지 않으면 예외를 발생시킬 수 있다.

## 6. 필드와 프로퍼티의 차이

| 구분 | 필드(Field) | 프로퍼티(Property) |
|---|---|---|
| 역할 | 실제 데이터 저장 | 데이터 접근 제어 |
| 선언 | `private int age;` | `public int Age { get; set; }` |
| 접근 제한 | 주로 private | public 등 지정 가능 |
| 값 검증 | 직접 구현 필요 | set 내부에서 가능 |
| 외부 접근 | 접근 제한자에 따름 | get/set에 따라 제어 |

**일반적인 작성 규칙**
- 필드: 주로 `private`
- 프로퍼티: 외부에서 사용할 경우 주로 `public`
- 자동 구현 프로퍼티: 별도 필드가 필요하지 않을 때 사용

## 7. 프로퍼티 초기화

프로퍼티를 선언할 때 기본값을 지정할 수 있다.

```csharp
public string Name { get; set; } = "홍길동";

public int Age { get; set; } = 20;
```

객체 생성 시 별도로 값을 지정하지 않아도 초기값이 설정된다.

## 8. 표현식 본문 프로퍼티 (Expression-bodied Property)

간단한 계산이나 값 반환만 필요할 때 화살표(`=>`)를 사용하여 작성할 수 있다.

```csharp
private int width = 10;
private int height = 20;

public int Area => width * height;
```

- `get`만 사용하는 읽기 전용 프로퍼티를 간결하게 표현할 수 있다.
- 계산 결과를 반환할 때 유용하다.

## 핵심 정리

| 문법 | 의미 |
|---|---|
| `get` | 값 읽기 |
| `set` | 값 변경 |
| `value` | set으로 전달된 값 |
| `{ get; set; }` | 자동 구현 프로퍼티 |
| `{ get; }` | 읽기 전용 프로퍼티 |
| `{ set; }` | 쓰기 전용 프로퍼티 |
| `{ get; private set; }` | 외부 읽기, 내부 변경 |
| `=>` | 표현식 본문 프로퍼티 |

**기억할 핵심**
- 필드는 데이터를 저장하고 프로퍼티는 데이터 접근을 제어한다.
- `get`은 값을 반환하고 `set`은 값을 설정한다.
- 자동 구현 프로퍼티는 컴파일러가 자동으로 backing field(숨겨진 필드)를 생성한다.
- `value`는 set 내부에서 사용할 수 있는 전달값이다.
- 프로퍼티를 활용하면 값 검증과 접근 제한을 쉽게 구현할 수 있다.
