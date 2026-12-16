# C# 인터페이스 (Interface)

## 1. 인터페이스란?

인터페이스(Interface)는 클래스가 구현해야 할 멤버의 규칙을 정의하는 구조이다.

클래스가 어떤 기능을 제공해야 하는지 약속하는 역할을 한다.

- 인터페이스는 기능의 규칙을 정의한다.
- 클래스는 인터페이스를 구현하여 해당 기능을 작성한다.
- 여러 클래스가 동일한 인터페이스를 구현할 수 있다.

## 2. 인터페이스 선언 및 구현

### 2-1. 인터페이스 선언

`interface` 키워드를 사용하여 선언한다.

```csharp
public interface IAnimal
{
    void Sound();
}
```

- 인터페이스 이름은 일반적으로 `I`로 시작한다.
- 메서드의 선언부만 작성하고 구현 내용은 작성하지 않는다. (기본적인 인터페이스 메서드 기준)

### 2-2. 인터페이스 구현

클래스에서 `:` 기호를 사용하여 인터페이스를 구현한다.

```csharp
public class Dog : IAnimal
{
    public void Sound()
    {
        Console.WriteLine("멍멍");
    }
}
```

- `: IAnimal`: IAnimal 인터페이스 구현
- `Sound()`: 인터페이스에서 정의한 메서드 구현
- 구현 멤버는 일반적으로 `public`으로 작성한다.

### 2-3. 인터페이스 사용

```csharp
IAnimal animal = new Dog();

animal.Sound();
```

인터페이스 타입으로 객체를 참조할 수 있다.

## 3. 인터페이스의 주요 특징

### 3-1. 다중 구현

C# 클래스는 여러 인터페이스를 동시에 구현할 수 있다.

```csharp
public interface IWalk
{
    void Walk();
}

public interface IRun
{
    void Run();
}

public class Person : IWalk, IRun
{
    public void Walk()
    {
        Console.WriteLine("걷기");
    }

    public void Run()
    {
        Console.WriteLine("달리기");
    }
}
```

- 여러 인터페이스를 쉼표로 구분하여 구현한다.
- 구현하는 모든 인터페이스의 필수 멤버를 구현해야 한다.

### 3-2. 인터페이스 상속

인터페이스도 다른 인터페이스를 상속할 수 있다.

```csharp
public interface IAnimal
{
    void Sound();
}

public interface IPet : IAnimal
{
    void Play();
}

public class Dog : IPet
{
    public void Sound()
    {
        Console.WriteLine("멍멍");
    }

    public void Play()
    {
        Console.WriteLine("놀기");
    }
}
```

`IPet`을 구현하는 클래스는 부모 인터페이스인 `IAnimal`의 멤버도 구현해야 한다.

## 4. 인터페이스와 추상 클래스의 차이

| 구분 | 인터페이스 | 추상 클래스 |
|---|---|---|
| 목적 | 구현 규칙 정의 | 공통 기능 및 구조 제공 |
| 선언 | `interface` | `abstract class` |
| 다중 상속/구현 | 여러 개 구현 가능 | 클래스는 하나만 상속 가능 |
| 필드 | 인스턴스 필드 불가 | 인스턴스 필드 가능 |
| 생성자 | 인스턴스 생성자 불가 | 생성자 가능 |
| 메서드 구현 | 구현 가능 (기본 구현 등) | 구현 가능 |
| 접근 제한자 | 멤버 종류에 따라 제한 | 다양한 접근 제한자 사용 |

**선택 기준**
- 인터페이스: 서로 다른 클래스에 공통된 기능 규칙을 적용할 때
- 추상 클래스: 여러 클래스가 공통된 필드와 기능을 공유할 때

## 5. 인터페이스와 다형성

인터페이스 타입으로 서로 다른 클래스의 객체를 참조할 수 있다.

```csharp
public interface IAnimal
{
    void Sound();
}

public class Dog : IAnimal
{
    public void Sound()
    {
        Console.WriteLine("멍멍");
    }
}

public class Cat : IAnimal
{
    public void Sound()
    {
        Console.WriteLine("야옹");
    }
}
```

```csharp
IAnimal dog = new Dog();
IAnimal cat = new Cat();

dog.Sound(); // 멍멍
cat.Sound(); // 야옹
```

- 동일한 인터페이스를 구현한 객체들을 같은 타입으로 다룰 수 있다.
- 실제 실행되는 메서드는 객체의 구현에 따라 달라진다.
- 이를 인터페이스를 활용한 다형성이라고 한다.

## 6. 명시적 인터페이스 구현

인터페이스의 멤버를 클래스의 일반 멤버와 구분하여 구현하는 방법이다.

```csharp
public interface IWalk
{
    void Move();
}

public class Person : IWalk
{
    void IWalk.Move()
    {
        Console.WriteLine("걷기");
    }
}
```

사용할 때는 인터페이스 타입으로 접근해야 한다.

```csharp
IWalk person = new Person();

person.Move();
```

- 클래스의 일반 멤버처럼 직접 호출할 수 없다.
- 인터페이스별로 동일한 이름의 메서드를 다르게 구현할 때 유용하다.

## 7. 인터페이스의 주요 활용

- 서로 다른 클래스에 동일한 기능 규칙 적용
- 클래스 간 결합도 감소
- 다형성을 통한 유연한 객체 관리
- 기능 구현과 사용 부분의 분리

## 핵심 정리

| 개념 | 설명 |
|---|---|
| interface | 인터페이스 선언 |
| `:` | 인터페이스 구현 또는 상속 |
| 다중 구현 | 하나의 클래스가 여러 인터페이스 구현 |
| 인터페이스 상속 | 인터페이스가 다른 인터페이스 상속 |
| 다형성 | 인터페이스 타입으로 여러 객체 사용 |
| 명시적 구현 | 인터페이스 멤버를 구분하여 구현 |

**기억할 핵심**
- 인터페이스는 클래스가 구현해야 할 기능의 규칙을 정의한다.
- 클래스는 여러 인터페이스를 동시에 구현할 수 있다.
- 인터페이스도 다른 인터페이스를 상속할 수 있다.
- 인터페이스 타입으로 객체를 참조하면 다형성을 활용할 수 있다.
- 인터페이스는 서로 다른 클래스 사이의 공통된 기능을 정의할 때 유용하다.
