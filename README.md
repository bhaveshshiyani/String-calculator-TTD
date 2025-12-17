# String Calculator Kata (Flutter/Dart)

A **String Calculator** implemented in Dart using **Test-Driven Development (TDD)** principles.


- Writing tests first, then implementing features.
- Incremental development and refactoring.
- Handling edge cases and exceptions.
- Clean, maintainable Dart code suitable for Flutter projects.
---

## Features

- **Add numbers from a string**
    - `""` → `0`
    - `"1"` → `1`
    - `"1,2"` → `3`

- **Multiple numbers**
    - `"1,2,3,4"` → `10`

- **Support for newlines**
    - `"1\n2,3"` → `6`

- **Custom delimiters**
    - `"//;\n1;2"` → `3`
    - `"//[***]\n1***2***3"` → `6`
    - `"//[*][%]\n1*2%3"` → `6`

- **Negative numbers throw exceptions**
    - `"1,-2,3,-4"` → `FormatException: negative numbers not allowed: -2,-4`

- **Multi-character and multiple custom delimiters** supported

---

## Project Structure

```bash
string_calculator/
│
├─ lib/
│ └─ string_calculator.dart # Implementation of the calculator
│
├─ test/
│ └─ string_calculator_test.dart # All TDD tests
│
├─ pubspec.yaml
└─ README.md
```

---

## Getting Started

1. **Clone the repository**:

```bash
git clone https://github.com/bhaveshshiyani/String-calculator-TTD.git
cd String-calculator-TTD
```
2. **Install dependencies**:
```bash
flutter pub get
```
2. **Run tests**:
```bash
flutter test
```

All tests should pass, demonstrating the correct behavior of the String Calculator.

**Example Usage**

import 'package:string_calculator/string_calculator.dart';
```dart
void main() {
  final calculator = StringCalculator();
  print(calculator.add(''));               // 0
  print(calculator.add('5'));              // 5
  print(calculator.add('1,2,3'));          // 6
  print(calculator.add('//;\n1;2;3'));     // 6
  print(calculator.add('//[***]\n1***2')); // 3
}
```
## TDD Approach

1. Start with **empty string** test.
2. Add **one number**.
3. Add **two numbers**.
4. Support **multiple numbers**.
5. Support **newlines** as separators.
6. Support **custom delimiters**.
7. Handle **negative numbers** with exceptions.
8. Support **multi-character and multiple custom delimiters**.
9. Refactor after each passing test.
