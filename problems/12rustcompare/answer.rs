use std::io;
use std::cmp::Ordering;

fn main() {
    // Read the target number
    let mut input = String::new();
    io::stdin().read_line(&mut input).expect("Failed to read line");
    let target: i32 = input.trim().parse().expect("Please type a number!");
    
    // Process exactly 3 guesses
    for _ in 0..3 {
        let mut guess_input = String::new();
        io::stdin().read_line(&mut guess_input).expect("Failed to read line");
        let guess: i32 = guess_input.trim().parse().expect("Please type a number!");
        
        // Compare guess with target and output result
        match guess.cmp(&target) {
            Ordering::Less => println!("Too small!"),
            Ordering::Greater => println!("Too big!"),
            Ordering::Equal => println!("Correct!"),
        }
    }
}