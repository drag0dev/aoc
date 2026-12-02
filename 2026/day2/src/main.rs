use std::fs::read_to_string;

fn letter_to_index(waypoint: &char) -> u64 {
    match waypoint {
        'r' => 1,
        'o' => 2,
        'y' => 3,
        'g' => 4,
        'b' => 5,
        'v' => 6,
        _ => unreachable!(""),
    }
}

fn part_one_sol(input: String) -> u64 {
    let mut current_waypoint: char = 'r';
    let mut distance_part_one = 0;
    for target_waypoint in input.chars() {
        let current_idx = letter_to_index(&current_waypoint);
        let target_idx = letter_to_index(&target_waypoint);
        if current_idx == target_idx {
            distance_part_one += 6;
        } else if target_idx > current_idx {
            distance_part_one += target_idx - current_idx;
            current_waypoint = target_waypoint;
        } else {
            distance_part_one += (6 - current_idx) + target_idx;
            current_waypoint = target_waypoint;
        }
    }
    distance_part_one
}

fn part_two_sol(input: String) -> String {
    let mut freq = [0; 6];
    for waypoint in input.chars() {
        freq[(letter_to_index(&waypoint) - 1) as usize] += 1;
    }
    format!(
        "{}{}{}{}{}{}",
        "r".repeat(freq[0]),
        "v".repeat(freq[5]),
        "b".repeat(freq[4]),
        "g".repeat(freq[3]),
        "y".repeat(freq[2]),
        "o".repeat(freq[1]),
    )
}

fn main() {
    let input = read_to_string("input").unwrap().trim().to_lowercase();
    let part_one = part_one_sol(input.clone());
    let part_two = part_one_sol(part_two_sol(input));
    println!("Part one: {part_one}");
    println!("Part one: {part_two}");
}
