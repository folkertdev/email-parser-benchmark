# We use nightly across all benchmarks for consistency.

TOOLCHAIN=stage1

cargo +$TOOLCHAIN build --release
cp "target/release/email-parser-benchmark" "target/release/vanilla"

RUSTFLAGS="-Cllvm-args=-enable-dfa-jump-thread" cargo +$TOOLCHAIN build --release
cp "target/release/email-parser-benchmark" "target/release/enable-dfa-jump-thread"

cargo +$TOOLCHAIN build --release --features="loop_match"
cp "target/release/email-parser-benchmark" "target/release/loop-match"

RUSTFLAGS="-Cllvm-args=-enable-dfa-jump-thread" cargo +$TOOLCHAIN build --release --features="loop_match"
cp "target/release/email-parser-benchmark" "target/release/loop-match-enable-dfa-jump-thread"

cargo +$TOOLCHAIN build --release --features="indirect_branch"
cp "target/release/email-parser-benchmark" "target/release/indirect-branch"

RUSTFLAGS="-Cllvm-args=-enable-dfa-jump-thread" cargo +$TOOLCHAIN build --release --features="indirect_branch"
cp "target/release/email-parser-benchmark" "target/release/indirect-branch-enable-dfa-jump-thread"

# Alternatively "hyperfine"
poop "./target/release/vanilla" \
     "./target/release/indirect-branch" \
     "./target/release/loop-match" \
     "./target/release/enable-dfa-jump-thread" \
     "./target/release/indirect-branch-enable-dfa-jump-thread" \
     "./target/release/loop-match-enable-dfa-jump-thread"
