# C# 대리자 (Delegate)

## 1. 대리자란?

대리자(Delegate)는 메서드를 참조할 수 있는 형식이다.

일반 변수에 값을 저장하듯이 대리자에는 메서드의 참조를 저장하고 호출할 수 있다.

- 메서드를 변수처럼 다룰 수 있다.
- 메서드를 다른 메서드의 매개변수로 전달할 수 있다.
- 저장된 메서드를 필요할 때 호출할 수 있다.
- 메서드의 매개변수와 반환 형식이 대리자의 선언과 일치해야 한다.

## 2. 대리자 선언 및 사용

### 2-1. 대리자 선언

`delegate` 키워드를 사용하여 선언한다.

```csharp
delegate void MyDelegate();
```

- `delegate`: 대리자 선언 키워드
- `void`: 참조할 메서드의 반환 형식
- `MyDelegate`: 대리자 이름
- `()`: 참조할 메서드의 매개변수

위 대리자는 매개변수가 없고 반환값이 없는 메서드만 참조할 수 있다.

### 2-2. 대리자에 메서드 연결

대리자와 동일한 매개변수 및 반환 형식을 가진 메서드를 연결한다.

```csharp
delegate void MyDelegate();

class Program
{
    static void Print()
    {
        Console.WriteLine("Hello");
    }

    static void Main()
    {
        MyDelegate del = Print;

        del();
    }
}
```

**실행 과정**

1. `MyDelegate` 대리자 선언
2. `Print()` 메서드 작성
3. `MyDelegate del = Print`로 메서드 연결
4. `del()`을 호출하면 연결된 `Print()` 실행

※ 메서드를 연결할 때는 `Print()`가 아니라 `Print`처럼 괄호 없이 작성한다.

## 3. 매개변수와 반환값이 있는 대리자

대리자는 참조하는 메서드의 매개변수와 반환 형식에 따라 선언해야 한다.

### 3-1. 매개변수가 있는 대리자

```csharp
delegate void MyDelegate(int number);

static void Print(int number)
{
    Console.WriteLine(number);
}

MyDelegate del = Print;

del(10);
```

- 대리자에 `int` 매개변수를 선언했다.
- 연결하는 메서드도 `int` 매개변수를 가져야 한다.
- `del(10)`을 호출하면 `Print(10)`이 실행된다.

### 3-2. 반환값이 있는 대리자

```csharp
delegate int MyDelegate(int a, int b);

static int Add(int a, int b)
{
    return a + b;
}

MyDelegate del = Add;

int result = del(10, 20);
```

- 반환 형식이 `int`인 대리자이다.
- 연결하는 메서드도 `int`를 반환해야 한다.
- `del(10, 20)`의 결과를 변수에 저장할 수 있다.

## 4. 멀티캐스트 대리자 (Multicast Delegate)

하나의 대리자에 여러 메서드를 연결하여 순서대로 실행하는 기능이다.

`+=` 연산자로 메서드를 추가하고 `-=` 연산자로 제거할 수 있다.

```csharp
delegate void MyDelegate();

static void Method1()
{
    Console.WriteLine("첫 번째 메서드");
}

static void Method2()
{
    Console.WriteLine("두 번째 메서드");
}

static void Method3()
{
    Console.WriteLine("세 번째 메서드");
}

MyDelegate del = Method1;

del += Method2;
del += Method3;

del();
```

**실행 결과**

```text
첫 번째 메서드
두 번째 메서드
세 번째 메서드
```

### 주요 연산자

| 연산자 | 역할 |
|---|---|
| `=` | 대리자에 메서드 연결 및 기존 목록 교체 |
| `+=` | 메서드 추가 |
| `-=` | 메서드 제거 |
| `()` | 연결된 메서드 실행 |

**주의사항**
- 여러 메서드를 연결하면 등록된 순서대로 실행된다.
- 연결된 메서드가 없으면 대리자 호출 시 예외가 발생할 수 있다.
- 반환값이 있는 멀티캐스트 대리자는 마지막으로 실행된 메서드의 반환값만 받을 수 있다.

## 5. 익명 메서드 (Anonymous Method)

메서드를 별도로 선언하지 않고 대리자에 직접 구현 내용을 작성하는 방법이다.

`delegate` 키워드를 사용한다.

```csharp
delegate void MyDelegate();

MyDelegate del = delegate()
{
    Console.WriteLine("익명 메서드 실행");
};

del();
```

- 별도의 메서드 이름이 필요하지 않다.
- 대리자를 선언하면서 실행할 내용을 작성할 수 있다.
- 간단한 작업에 사용할 수 있다.

## 6. 람다식 (Lambda Expression)

익명 메서드를 더 간결하게 표현하는 방법이다.

`=>` 기호를 사용한다.

```csharp
delegate void MyDelegate();

MyDelegate del = () =>
{
    Console.WriteLine("람다식 실행");
};

del();
```

### 매개변수가 있는 람다식

```csharp
delegate int MyDelegate(int a, int b);

MyDelegate del = (a, b) => a + b;

int result = del(10, 20);
```

- `(a, b)`: 매개변수
- `=>`: 람다 연산자
- `a + b`: 실행 내용 및 반환값

### 표현 방식 비교

```csharp
// 일반 메서드
static int Add(int a, int b)
{
    return a + b;
}

// 익명 메서드
MyDelegate del1 = delegate(int a, int b)
{
    return a + b;
};

// 람다식
MyDelegate del2 = (a, b) => a + b;
```

세 가지 모두 동일한 계산을 수행할 수 있다.

## 7. 제네릭 대리자

매번 대리자를 직접 선언하지 않아도 .NET에서 제공하는 제네릭 대리자를 사용할 수 있다.

대표적으로 `Action`, `Func`, `Predicate`가 있다.

### 7-1. Action

반환값이 없는 메서드를 참조할 때 사용한다.

```csharp
Action<string> action = message =>
{
    Console.WriteLine(message);
};

action("Hello");
```

- 매개변수는 여러 개 지정할 수 있다.
- 반환 형식은 항상 `void`이다.

```csharp
Action<int, int> action = (a, b) =>
{
    Console.WriteLine(a + b);
};
```

### 7-2. Func

반환값이 있는 메서드를 참조할 때 사용한다.

```csharp
Func<int, int, int> func = (a, b) => a + b;

int result = func(10, 20);
```

- 마지막 제네릭 형식이 반환 형식이다.
- 앞의 제네릭 형식들은 매개변수 형식이다.

위 예제는 `int` 매개변수 2개를 받고 `int`를 반환한다.

### 7-3. Predicate

하나의 매개변수를 받아 `bool`을 반환하는 대리자이다.

```csharp
Predicate<int> predicate = number => number > 10;

bool result = predicate(20);
```

- 매개변수는 하나이다.
- 반환 형식은 항상 `bool`이다.
- 조건 검사에 자주 사용한다.

### Action, Func, Predicate 비교

| 대리자 | 매개변수 | 반환값 |
|---|---|---|
| Action | 0개 이상 | void |
| Func | 0개 이상 | 마지막 제네릭 형식 |
| Predicate | 1개 | bool |

## 8. 대리자와 이벤트(Event)의 관계

이벤트(Event)는 대리자를 기반으로 동작하며, 특정 상황이 발생했을 때 등록된 메서드를 실행하는 기능이다.

대리자가 메서드를 참조하고 호출하는 기능이라면, 이벤트는 특정 상황이 발생했다는 사실을 외부에 알리는 역할을 한다.

```csharp
public delegate void MyDelegate();

public class Button
{
    public event MyDelegate Click;

    public void OnClick()
    {
        Click?.Invoke();
    }
}
```

사용하는 쪽에서는 다음과 같이 이벤트에 메서드를 등록한다.

```csharp
Button button = new Button();

button.Click += () =>
{
    Console.WriteLine("버튼 클릭!");
};

button.OnClick();
```

- `event`: 이벤트 선언 키워드
- `+=`: 이벤트에 실행할 메서드 등록
- `-=`: 이벤트에서 메서드 제거
- `?.Invoke()`: 등록된 메서드가 있을 때 이벤트 호출

**대리자와 이벤트의 차이**

| 구분 | 대리자 | 이벤트 |
|---|---|---|
| 역할 | 메서드 참조 및 호출 | 특정 상황 발생 알림 |
| 메서드 등록 | 가능 | 가능 |
| 메서드 제거 | 가능 | 가능 |
| 외부에서 직접 호출 | 가능 (접근 가능한 경우) | 선언한 클래스 외부에서는 직접 호출 불가 |

## 9. 대리자의 주요 활용

- 이벤트 처리: 버튼 클릭, 키보드 입력 등
- 콜백(Callback): 작업이 완료되었을 때 특정 메서드 실행
- 메서드 전달: 메서드를 다른 메서드의 인자로 전달
- LINQ: 조건 검색 및 데이터 처리에 람다식 활용
- 비동기 작업: 작업 완료 후 실행할 동작 지정

## 핵심 정리

| 개념 | 설명 |
|---|---|
| delegate | 대리자 선언 |
| 메서드 연결 | 대리자에 메서드 참조 저장 |
| `()` | 대리자 호출 |
| `+=` | 메서드 추가 |
| `-=` | 메서드 제거 |
| 익명 메서드 | 이름 없이 메서드 구현 |
| 람다식 | 익명 메서드를 간결하게 표현 |
| Action | 반환값이 없는 대리자 |
| Func | 반환값이 있는 대리자 |
| Predicate | bool을 반환하는 대리자 |
| event | 대리자를 기반으로 한 이벤트 기능 |

**기억할 핵심**
- 대리자는 메서드를 참조하는 형식이다.
- 대리자에 연결하는 메서드는 매개변수와 반환 형식이 일치해야 한다.
- 하나의 대리자에 여러 메서드를 연결할 수 있다.
- 람다식은 메서드를 간결하게 표현할 수 있다.
- Action, Func, Predicate는 자주 사용하는 제네릭 대리자이다.
- 이벤트는 대리자를 기반으로 특정 상황을 알리는 기능이다.
