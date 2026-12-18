//
//  StringAppendOperators.swift
//  skyRoute66 String Operators
//
//  Created by Harrison Kong on 12/17/2026.
//  Copyright © 2026 Harrison Kong / skyRoute66 . All rights reserved.
//

///  MIT License
///
///  Copyright (c) 2026 Harrison Kong / skyRoute66
///
///  Permission is hereby granted, free of charge, to any person obtaining a copy
///  of this software and associated documentation files (the "Software"), to deal
///  in the Software without restriction, including without limitation the rights
///  to use, copy, modify, merge, publish, distribute, sublicense, and/or sell/
///  copies of the Software, and to permit persons to whom the Software is
///  furnished to do so, subject to the following conditions:
///
///  The above copyright notice and this permission notice shall be included in all
///  copies or substantial portions of the Software.
///
///  THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
///  IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
///  FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
///  AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
///  LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
///  OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
///  SOFTWARE.

//  Version: 1.0.0
//
//  Version History
//  -----------------------------------------------------------------
//  1.0.0     - 2026/12/17 initial release

/*

 SYMBOL CONVENTIONS
 ------------------
 
 Use this convention to interpret the meaning of the operators:
 
 ||             Space
 ¶              Newline character
 <>             Empty
 <->            Not empty
 +=             Append and mutate
 ++             Insert and mutate
 +              Return modified copy
 
 ===============================================================
 
 In the following tables, `lhs` refers to the left-hand operand
 and `rhs` refers to the right-hand operand.
 
 String Append Operators (Non-Mutating)
 --------------------------------------
 ||+=           Append with preceding space
 <->||+=        Append, with preceding space if original string is not empty
 +=||           Append with terminating space
 ||+=¶          Append with preceding space and terminating newline character
 <->||+=¶       Append, with preceding space and terminating newline character if original string is not empty, and always with a terminating newline character
 ¶+=            Append with preceding newline character
 <>¶+=          Append, with preceding newline if original string is empty
 ¶<->+=         Append with preceding newline character ONLY if additional string is not empty
 +=¶            Append with terminating newline character
 ¶+=¶           Append, with preceding and terminating newline character

 Newline Insertion Operators (Mutating)
 --------------------------------------
 ++¶            Append newline character
 ¶++            Prepend newline character
 <>++¶          Append newline character if original string is empty
 <->++¶         Append newline character if original string is not empty
 <->¶++         Prepend newline character if original string is not empty

 Newline Insertion Operators (Non-Mutating)
 ------------------------------------------
 +¶             Return string with terminating newline character
 ¶+             Return string with preceding newline character
 
*/

import Foundation

// define our custom operator precedence

precedencegroup StringOperatorPrecedence {
    lowerThan : AssignmentPrecedence
    associativity : left
    assignment : true
}

// 1. append with preceding space

infix operator ||+= : StringOperatorPrecedence

@discardableResult
public func ||+= (lhs: inout String, rhs: String) -> String {
    lhs += " " + rhs
    return lhs
}

// 2. append with preceding space if original string is not empty

infix operator <->||+= : StringOperatorPrecedence

@discardableResult
public func <->||+= (lhs: inout String, rhs: String) -> String {
    if lhs.count > 0 { lhs += " " }
    lhs += rhs
    return lhs
}

// 3. append with terminating space

infix operator +=|| : StringOperatorPrecedence

@discardableResult
public func +=|| (lhs: inout String, rhs: String) -> String {
    lhs += rhs + " "
    return lhs
}

// 4. append with preceding space and terminating newline character

infix operator ||+=¶ : StringOperatorPrecedence

@discardableResult
public func ||+=¶ (lhs: inout String, rhs: String) -> String {
    lhs += " " + rhs + "\n"
    return lhs
}

// 5. append, with preceding space if original string is not empty
//    and always with a terminating newline character

infix operator <->||+=¶ : StringOperatorPrecedence

@discardableResult
public func <->||+=¶ (lhs: inout String, rhs: String) -> String {
    if lhs.count > 0 { lhs += " " }
    lhs += rhs + "\n"
    return lhs
}

// 6. append with preceding newline character

infix operator ¶+= : StringOperatorPrecedence

@discardableResult
public func ¶+=(lhs: inout String, rhs: String) -> String {
    lhs += "\n" + rhs
    return lhs
}

// 7. append, with preceding newline character if original string is empty

infix operator <>¶+= : StringOperatorPrecedence

@discardableResult
public func <>¶+=(lhs: inout String, rhs: String) -> String {
    if lhs.count == 0 { lhs += "\n" }
    lhs += rhs
    return lhs
}

// 8. append with preceding newline character if additional string is not empty

infix operator ¶<->+= : StringOperatorPrecedence

@discardableResult
public func ¶<->+=(lhs: inout String, rhs: String) -> String {
    if rhs.count > 0 { lhs += "\n" + rhs }
    return lhs
}

// 9. append with terminating newline character

infix operator +=¶ : StringOperatorPrecedence

@discardableResult
public func +=¶ (lhs: inout String, rhs: String) -> String {
    lhs += rhs + "\n"
    return lhs
}

// 10. append, with preceding and terminating newline characters

infix operator ¶+=¶ : StringOperatorPrecedence

@discardableResult
public func ¶+=¶ (lhs: inout String, rhs: String) -> String {
    lhs += "\n" + rhs + "\n"
    return lhs
}

// 11. append a newline character (for mutables)

postfix operator ++¶

@discardableResult
public postfix func ++¶ (lhs: inout String) -> String {
    lhs += "\n"
    return lhs
}


// 12. prepend a newline character (for mutables)

postfix operator ¶++

@discardableResult
public postfix func ¶++ (lhs: inout String) -> String {
    lhs = "\n" + lhs
    return lhs
}

// 13. append a newline character if original string is empty (for mutables)

postfix operator <>++¶

@discardableResult
public postfix func <>++¶ (lhs: inout String) -> String {
    if lhs.count == 0 { lhs += "\n" }
    return lhs
}

// 14. append a newline character if original string is NOT empty (for mutables)

postfix operator <->++¶

@discardableResult
public postfix func <->++¶ (lhs: inout String) -> String {
    if lhs.count > 0 { lhs += "\n" }
    return lhs
}

// 15. prepend a newline character if original string is NOT empty (for mutables)

postfix operator <->¶++

@discardableResult
public postfix func <->¶++ (lhs: inout String) -> String {
    if lhs.count > 0 { lhs = "\n" + lhs }
    return lhs
}

// append just a newline character (for immutables)

postfix operator +¶

@discardableResult
public postfix func +¶ (lhs: String) -> String {
    return lhs + "\n"
}

// prefix just a newline character (for immutables)

prefix operator ¶+

@discardableResult
public prefix func ¶+ (lhs: String) -> String {
    return "\n" + lhs
}
