use std::fs::read_to_string;

fn main() {
    let input = read_to_string("input").unwrap();
    let input = input.trim();
    let mut count: Vec<u64> = vec![0; 1000];
    for id in input.lines() {
        let id = id.parse::<usize>().unwrap();
        count[id] += 1;
    }
    let mut freq: Vec<(u64, u64)> = Vec::with_capacity(1000);
    for (index, count) in count.iter().enumerate() {
        if count > &0 {
            freq.push((index as u64, *count));
        }
    }
    freq.sort_unstable_by_key(|a| std::cmp::Reverse(a.1));
    let part_one = freq[0].0 * freq[1].0 * freq[2].0;
    let len = freq.len();
    let part_two = freq[len-1].0 * freq[len-2].0 * freq[len-3].0;
    println!("Part one: {part_one}");
    println!("Part two: {part_two}");
}
