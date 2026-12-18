# <img src="./docs/logo256.jpg" width="40" height="40" alt="skyRoute66 logo" style="vertical-align:middle"> SR66StringOperators

#### A lightweight collection of 17 custom Swift operators for expressive string concatenation, whitespace insertion, and conditional newline formatting. Zero dependencies.

![Swift](https://img.shields.io/static/v1?label=Swift&message=6.0%20or%20above&color=%23FF4400&style=plastic)
![iOS](https://img.shields.io/static/v1?label=iOS&message=13.0%20or%20above&color=yellow&style=plastic)
![License](https://img.shields.io/static/v1?label=license&message=MIT&color=green&style=plastic)
![Category](https://img.shields.io/static/v1?label=category&message=Utilities&color=blue&style=plastic)

---

## VERSION HISTORY

| Version | Date | Description | Author |
| :--- | :--- | :--- | :--- |
| v1.0.0 | 2026-12-17 | Initial release | @harrisonkong |
| v1.0.1 | 2026-12-18 | Documentation correction | @harrisonkong |

## MINIMUM REQUIREMENTS

**Swift** 6.0 or above

**iOS** 13.0 or above

## DEPENDENCIES

**None**

## WHAT IS IT?

**SR66StringOperators** is a lightweight, dependency-free **Swift** package that provides 17 custom string operators for concise and expressive string composition. It simplifies common string manipulation tasks, including appending text, inserting spaces and newlines, and conditionally adding separators based on string contents. Built entirely with the Swift standard library, it requires no additional libraries or frameworks—not even Foundation.

### Example
Construct a mailing address without manually managing spaces, newlines, or empty address components.

```swift
import SR66StringOperators

let firstName = "John"
let lastName = "Smith"
let street = "123 Main Street"
let suite = ""
let city = "San Francisco"
let state = "CA"
let zipCode = "94102"

var address = ""

address <->||+= firstName
address <->||+= lastName
address ¶+= street
address ¶<->+= suite
address ¶+= city
address ||+= state
address ||+= zipCode

print(address)
```

Output:

```text
John Smith
123 Main Street
San Francisco CA 94102
```

Notice that the empty suite does not produce an unnecessary blank line, and the first name is appended without a leading space. No explicit conditional statements are required.

Without using the custom operators:

```swift
var address = ""

if !address.isEmpty { address += " " }
address += firstName

if !address.isEmpty { address += " " }
address += lastName

address += "\n" + street

if !suite.isEmpty {
    address += "\n" + suite
}

address += "\n" + city
address += " " + state
address += " " + zipCode

print(address)
```

## INSTALLATION

### Swift Package Manager

In Xcode, select:

**File → Add Package Dependencies...**

Enter the Git repository URL:

```url
https://github.com/harrisonkong/SR66StringOperators
```

Add the `SR66StringOperators` package product to your application target.

Import the package in source files that use it:

```swift
import SR66StringOperators
```

## HOW TO USE IT

### Symbol Convention

Use this convention to interpret the meaning of the operators:

| Symbol | Description |
| ------ | :----------- |
| `\|\|` | Space |
| `¶` | Newline character|
| `<>` | Empty |
| `<->` | Not empty |
| `+=` | Append and mutate |
| `++` | Insert and mutate |
| `+` | Return modified copy |

---

In the following tables, `lhs` refers to the left-hand operand and `rhs` refers to the right-hand operand.

### String Append Operators (Mutating)

| Operator | Description |
| -------- | :----------- |
| `\|\|+=` | Append with preceding space |
| `<->\|\|+=` | Append, with preceding space if original string is not empty |
| `+=\|\|` | Append with terminating space |
| `\|\|+=¶` | Append with preceding space and terminating newline character |
| `<->\|\|+=¶` | Append, with preceding space and terminating newline character if original string is not empty, and always with a terminating newline character |
| `¶+=` | Append with preceding newline character |
| `<>¶+=` | Append, with preceding newline if original string is empty |
| `¶<->+=` | Append with preceding newline character **ONLY** if additional string is not empty |
| `+=¶` | Append with terminating newline character |
| `¶+=¶` | Append, with preceding and terminating newline character |


### Unary Newline Insertion Operators (Mutating)

| Operator | Description |
| -------- | :----------- |
| `++¶` | Append newline character |
| `¶++` | Prepend newline character |
| `<>++¶` | Append newline character if string is empty |
| `<->++¶` | Append newline character if string is not empty |
| `<->¶++` | Prepend newline character if string is not empty |

### Unary Newline Insertion Operators (Non-mutating)

| Operator | Description |
| -------- | ----------- |
| `+¶` | Return string with terminating newline character |
| `¶+` | Return string with preceding newline character |

## KNOWN ISSUES

There are no known issues currently.

## LICENSE

`SR66StringOperators` is available under the [MIT License](LICENSE).

