use std::{collections::BTreeMap, thread, time::Instant};
fn count(text: &str) -> BTreeMap<String, usize> {
    let mut m = BTreeMap::new();
    for w in text.split(|c: char| !c.is_alphabetic()).filter(|w| !w.is_empty()) {
        *m.entry(w.to_lowercase()).or_insert(0) += 1;
    }
    m
}
fn main() {
    let input = include_str!("sample.txt").repeat(20000);
    let lines: Vec<&str> = input.lines().collect();
    let t = Instant::now(); let serial = count(&input); let serial_time = t.elapsed();
    let t = Instant::now();
    let parallel = thread::scope(|s| {
        let handles: Vec<_> = lines.chunks((lines.len()+3)/4).map(|part| s.spawn(move || {
            count(&part.join("\n"))
        })).collect();
        let mut total = BTreeMap::new();
        for h in handles { for (k,v) in h.join().unwrap() { *total.entry(k).or_insert(0) += v; } }
        total
    });
    let parallel_time = t.elapsed();
    assert_eq!(serial, parallel);
    println!("{:?}\nserial={:?} parallel={:?}",parallel,serial_time,parallel_time);
}
