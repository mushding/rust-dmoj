#!/bin/bash

# 問題 2: rustcompare3
cd site && /home/ubuntu/dmojsite/bin/python manage.py create_problem rustcompare3 "數字比較遊戲" "# 數字比較遊戲

實作一個簡化的猜數字遊戲。程式會給定一個目標數字，使用者可以進行最多 3 次猜測。對於每次猜測，程式會告訴使用者猜測是太大、太小還是正確。

This problem focuses on practicing comparison operations and match expressions.

## Input Specification

The first line contains the target number. The next three lines contain the user's guesses.

**Constraints:**
- \$1 \\leq \\text{target} \\leq 100\$
- \$1 \\leq \\text{guess} \\leq 100\$

## Output Specification

For each guess, output:
- \"Too small!\" if the guess is less than the target
- \"Too big!\" if the guess is greater than the target  
- \"Correct!\" if the guess equals the target

## Sample Input 1
\`\`\`
50
45
55
50
\`\`\`

## Sample Output 1
\`\`\`
Too small!
Too big!
Correct!
\`\`\`

## Sample Input 2
\`\`\`
25
30
20
25
\`\`\`

## Sample Output 2
\`\`\`
Too big!
Too small!
Correct!
\`\`\`

## Sample Input 3
\`\`\`
75
75
80
70
\`\`\`

## Sample Output 3
\`\`\`
Correct!
Too big!
Too small!
\`\`\`

## Input Reading Hints

For Rust beginners, here's how to read the input:

1. Read the target number first using the same pattern as before
2. Use a loop to read exactly 3 guesses
3. For each guess, compare it with the target using \`.cmp()\`
4. Use a match expression to handle the comparison result

**Example parsing pattern:**
\`\`\`rust
// Read target
let mut input = String::new();
io::stdin().read_line(&mut input).unwrap();
let target: i32 = input.trim().parse().expect(\"Please type a number!\");

// Read and process guesses
for _ in 0..3 {
    let mut guess_input = String::new();
    io::stdin().read_line(&mut guess_input).unwrap();
    let guess: i32 = guess_input.trim().parse().expect(\"Please type a number!\");
    // Compare and output result
}
\`\`\`

## Language Restriction

This problem only accepts solutions written in **Rust**.

## Rust Solution Template

\`\`\`rust
use std::io;
use std::cmp::Ordering;

fn main() {
    // Read the target number
    let mut input = String::new();
    io::stdin().read_line(&mut input).expect(\"Failed to read line\");
    let target: i32 = input.trim().parse().expect(\"Please type a number!\");
    
    // Process exactly 3 guesses
    for _ in 0..3 {
        let mut guess_input = String::new();
        io::stdin().read_line(&mut guess_input).expect(\"Failed to read line\");
        let guess: i32 = guess_input.trim().parse().expect(\"Please type a number!\");
        
        // TODO: Implement the comparison logic here
        // Hint: Use guess.cmp(&target) and match expression
        // Your code here
    }
}
\`\`\`

## Constraints

- Time limit: 2.0 seconds
- Memory limit: 64 MB
- Language: Rust only" "Simple Math" "Uncategorized" --author admin --public --languages RUST

# 問題 3: rustguess5
cd ../site && /home/ubuntu/dmojsite/bin/python manage.py create_problem rustguess5 "進階猜數字遊戲" "# 進階猜數字遊戲

實作一個完整的猜數字遊戲模擬器。給定一個目標數字和一系列使用者輸入，模擬遊戲過程直到猜中為止或遇到無效輸入。

This problem focuses on practicing advanced game logic with error handling and complex control flow.

## Input Specification

The first line contains the target number. Following lines contain user inputs (either numbers or text like \"quit\").

**Constraints:**
- \$1 \\leq \\text{target} \\leq 100\$
- Input will contain at most 20 lines
- Invalid inputs should be ignored (continue asking)
- Game ends when target is guessed or \"quit\" is encountered

## Output Specification

For each valid number input, output the comparison result. For invalid inputs, output \"Invalid input, try again!\". When the game ends, output either \"You win!\" or \"Game ended.\"

## Sample Input 1
\`\`\`
42
30
50
abc
42
\`\`\`

## Sample Output 1
\`\`\`
Too small!
Too big!
Invalid input, try again!
You win!
\`\`\`

## Sample Input 2
\`\`\`
25
quit
\`\`\`

## Sample Output 2
\`\`\`
Game ended.
\`\`\`

## Sample Input 3
\`\`\`
60
70
50
65
55
60
\`\`\`

## Sample Output 3
\`\`\`
Too big!
Too small!
Too big!
Too small!
You win!
\`\`\`

## Input Reading Hints

For Rust beginners, here's how to read the input:

1. Read the target number first
2. Use a loop to continuously read inputs until game ends
3. Try to parse each input as a number using match on Result
4. Handle both valid numbers and invalid inputs appropriately
5. Check for \"quit\" command explicitly

**Example parsing pattern:**
\`\`\`rust
// Read target
let mut input = String::new();
io::stdin().read_line(&mut input).unwrap();
let target: i32 = input.trim().parse().expect(\"Please type a number!\");

// Game loop
loop {
    let mut guess_input = String::new();
    if io::stdin().read_line(&mut guess_input).is_err() {
        break;
    }
    
    let input_str = guess_input.trim();
    if input_str == \"quit\" {
        println!(\"Game ended.\");
        break;
    }
    
    match input_str.parse::<i32>() {
        Ok(guess) => {
            // Handle valid number
        },
        Err(_) => {
            println!(\"Invalid input, try again!\");
            continue;
        }
    }
}
\`\`\`

## Language Restriction

This problem only accepts solutions written in **Rust**.

## Rust Solution Template

\`\`\`rust
use std::io;
use std::cmp::Ordering;

fn main() {
    // Read the target number
    let mut input = String::new();
    io::stdin().read_line(&mut input).expect(\"Failed to read line\");
    let target: i32 = input.trim().parse().expect(\"Please type a number!\");
    
    // Game loop - continue until win or quit
    loop {
        let mut guess_input = String::new();
        if io::stdin().read_line(&mut guess_input).is_err() {
            break;
        }
        
        let input_str = guess_input.trim();
        
        // TODO: Implement the complete game logic here
        // Hint: Handle \"quit\", invalid input, and number comparison
        // Use match on parse() result for error handling
        // Your code here
    }
}
\`\`\`

## Constraints

- Time limit: 2.0 seconds
- Memory limit: 64 MB
- Language: Rust only" "Simple Math" "Uncategorized" --author admin --public --languages RUST

echo "所有問題創建完成！"