# Rust Study Group Learning History

This file tracks the cumulative learning progress for the Rust study group, providing context for AI problem generation.

## Session Overview

- **Current Session**: 1 (based on existing problems 11rustinput, 12rustcompare, 13rustguess)
- **Total Problems Generated**: 3
- **Difficulty Distribution**: 1⭐ (1), 3⭐ (1), 5⭐ (1)

## Problem Numbering System

**Format**: XY where:
- **X**: Session number (1, 2, 3, ...)
- **Y**: Difficulty level (1=⭐, 2=⭐⭐⭐, 3=⭐⭐⭐⭐⭐)

**Examples**:
- `11rustinput` = Session 1, Difficulty 1 (⭐)
- `12rustcompare` = Session 1, Difficulty 2 (⭐⭐⭐)
- `13rustguess` = Session 1, Difficulty 3 (⭐⭐⭐⭐⭐)

## Session 1: Rust Guessing Game Fundamentals

**Learning Material**: Programming a Guessing Game (Rust Book Chapter)

**Date**: 2025-09-03

### Key Concepts Taught
1. **User Input & Output**
   - `std::io` module
   - `stdin().read_line()`
   - `println!` macro
   
2. **String Handling**
   - `String::new()`
   - `.trim()` method
   - `.parse()` method
   
3. **Variables & Mutability**
   - `let` vs `let mut`
   - Variable shadowing
   
4. **Comparison Operations**
   - `std::cmp::Ordering`
   - `.cmp()` method
   
5. **Pattern Matching**
   - `match` expressions
   - `Ok()` and `Err()` variants
   
6. **Control Flow**
   - `loop` keyword
   - `break` and `continue`
   
7. **Error Handling**
   - `Result` type
   - `.expect()` method
   
8. **External Dependencies**
   - `rand` crate
   - `gen_range()` method

### Problems Generated

#### 11rustinput (⭐ Basic Input Practice)
- **Concept Focus**: Basic input/output and string parsing
- **Skills**: `std::io`, `stdin().read_line()`, `.trim()`, `.parse()`
- **Problem**: Read integer and output it multiplied by 2
- **Complexity**: 3-5 lines of core logic
- **Database Code**: `rustinput1`

#### 12rustcompare (⭐⭐⭐ Number Comparison Game)
- **Concept Focus**: Comparison operations and match expressions
- **Skills**: Input handling + comparison + loops + conditionals
- **Problem**: Simplified guessing game with 3 attempts
- **Complexity**: 10-20 lines of core logic
- **Database Code**: `rustcompare3`

#### 13rustguess (⭐⭐⭐⭐⭐ Advanced Guessing Game)
- **Concept Focus**: Complete game logic with error handling
- **Skills**: All session concepts + complex control flow
- **Problem**: Complete guessing game simulator with invalid input handling
- **Complexity**: 20+ lines of core logic
- **Database Code**: `rustguess5`

### Cumulative Knowledge Base

**Available for Future Sessions**:
- Basic syntax: `fn main()`, `println!()`
- Variables: `let`, `let mut`, shadowing
- Input/Output: `std::io`, `stdin().read_line()`
- String operations: `String::new()`, `.trim()`, `.parse()`
- Comparison: `std::cmp::Ordering`, `.cmp()`
- Pattern matching: `match`, `Ok()`, `Err()`
- Control flow: `loop`, `break`, `continue`, `if`/`else`
- Error handling: `Result`, `.expect()`
- External crates: `rand`, `gen_range()`

## Session 2: [To be added when new session occurs]

**Learning Material**: [Next chapter/topic]

**Date**: [Date]

### Key Concepts Taught
[New concepts for session 2]

### Problems Generated
[Problems 21, 22, 23]

### Updated Cumulative Knowledge Base
[All previous concepts + new session 2 concepts]

---

## Usage Instructions for AI

When generating new problems, reference this history to:

1. **Determine Session Number**: Look at the highest existing session number and increment by 1
2. **Apply Difficulty Rules**:
   - **1⭐ problems**: Use ONLY concepts from the current session
   - **3⭐ problems**: Use current session + previous sessions' concepts  
   - **5⭐ problems**: Use ALL accumulated knowledge from all sessions
3. **Maintain Progression**: Each session should build upon previous learning
4. **Ensure Uniqueness**: Avoid duplicating problem types from previous sessions

## File Structure Template

For each session, maintain this structure:
```
problems/
├── XYproblemname/
│   ├── XYproblemname.1.in
│   ├── XYproblemname.1.out
│   ├── XYproblemname.2.in
│   ├── XYproblemname.2.out
│   ├── XYproblemname.3.in
│   ├── XYproblemname.3.out
│   ├── XYproblemname.zip
│   ├── answer.rs
│   └── init.yml
└── history.md (this file)
```

Where XY follows the numbering convention (Session X, Difficulty Y).