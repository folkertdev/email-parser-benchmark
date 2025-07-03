# We use nightly across all benchmarks for consistency.

cargo +nightly build --release
cp "target/release/email-parser-benchmark" "target/release/nightly"

RUSTFLAGS="-Cllvm-args=-enable-dfa-jump-thread" cargo +nightly build --release
cp "target/release/email-parser-benchmark" "target/release/enable-dfa-jump-thread"

cargo +nightly build --release --features="loop_match"
cp "target/release/email-parser-benchmark" "target/release/loop-match"

RUSTFLAGS="-Cllvm-args=-enable-dfa-jump-thread" cargo +nightly build --release --features="loop_match"
cp "target/release/email-parser-benchmark" "target/release/loop-match-enable-dfa-jump-thread"

# Alternatively "hyperfine"
poop "./target/release/nightly"  "./target/release/enable-dfa-jump-thread" "./target/release/loop-match" "./target/release/loop-match-enable-dfa-jump-thread"
