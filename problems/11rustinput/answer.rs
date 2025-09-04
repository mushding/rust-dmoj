use std::io;

fn main() {
    // Read input from standard input
    let mut input = String::new();
    io::stdin().read_line(&mut input).expect("Failed to read line");
    
    // Parse the input into an integer
    let n: i32 = input.trim().parse().expect("Please type a number!");
    
    // Multiply by 2 and output the result
    let result = n * 2;
    println!("{}", result);
}