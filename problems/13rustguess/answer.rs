use std::io;
use std::cmp::Ordering;

fn main() {
    // Read the target number
    let mut input = String::new();
    io::stdin().read_line(&mut input).expect("Failed to read line");
    let target: i32 = input.trim().parse().expect("Please type a number!");
    
    // Game loop - continue until win or quit
    loop {
        let mut guess_input = String::new();
        if io::stdin().read_line(&mut guess_input).is_err() {
            break;
        }
        
        let input_str = guess_input.trim();
        
        // Check for quit command
        if input_str == "quit" {
            println!("Game ended.");
            break;
        }
        
        // Try to parse input as number
        match input_str.parse::<i32>() {
            Ok(guess) => {
                // Valid number - compare with target
                match guess.cmp(&target) {
                    Ordering::Less => println!("Too small!"),
                    Ordering::Greater => println!("Too big!"),
                    Ordering::Equal => {
                        println!("You win!");
                        break;
                    }
                }
            },
            Err(_) => {
                // Invalid input
                println!("Invalid input, try again!");
                continue;
            }
        }
    }
}