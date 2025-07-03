# Benchmarks `#[loop_match]` on an email address parser

Originally this parser is from [comrak](https://docs.rs/comrak/latest/comrak/), a rust mardown parser.

## Results 

```
Benchmark 1 (8 runs): ./target/release/nightly
  measurement          mean ± σ            min … max           outliers         delta
  wall_time           706ms ± 3.20ms     703ms …  713ms          1 (13%)        0%
  peak_rss           1.98MB ± 84.0KB    1.84MB … 2.10MB          0 ( 0%)        0%
  cpu_cycles         3.12G  ± 14.1M     3.10G  … 3.15G           0 ( 0%)        0%
  instructions       9.44G  ±  173      9.44G  … 9.44G           0 ( 0%)        0%
  cache_references    131K  ± 90.0K     66.5K  …  336K           1 (13%)        0%
  cache_misses       19.8K  ± 21.6K     8.05K  … 72.0K           1 (13%)        0%
  branch_misses      49.1K  ± 40.8K     10.5K  …  128K           0 ( 0%)        0%
Benchmark 2 (11 runs): ./target/release/enable-dfa-jump-thread
  measurement          mean ± σ            min … max           outliers         delta
  wall_time           476ms ± 1.54ms     473ms …  477ms          0 ( 0%)        🚀- 32.6% ±  0.3%
  peak_rss           2.03MB ± 68.5KB    1.97MB … 2.10MB          0 ( 0%)          +  2.2% ±  3.7%
  cpu_cycles         2.11G  ± 3.40M     2.11G  … 2.12G           0 ( 0%)        🚀- 32.3% ±  0.3%
  instructions       5.90G  ±  267      5.90G  … 5.90G           0 ( 0%)        🚀- 37.6% ±  0.0%
  cache_references   50.8K  ± 13.4K     36.7K  … 77.1K           0 ( 0%)        🚀- 61.1% ± 44.1%
  cache_misses       8.57K  ±  956      7.54K  … 10.5K           0 ( 0%)          - 56.7% ± 68.7%
  branch_misses       226K  ± 34.4K      208K  …  308K           0 ( 0%)        💩+361.2% ± 74.2%
Benchmark 3 (18 runs): ./target/release/loop-match
  measurement          mean ± σ            min … max           outliers         delta
  wall_time           286ms ± 2.80ms     283ms …  294ms          0 ( 0%)        🚀- 59.4% ±  0.4%
  peak_rss           2.06MB ± 60.4KB    1.97MB … 2.10MB          0 ( 0%)          +  3.9% ±  3.0%
  cpu_cycles         1.26G  ± 11.6M     1.25G  … 1.29G           0 ( 0%)        🚀- 59.6% ±  0.3%
  instructions       5.29G  ±  227      5.29G  … 5.29G           2 (11%)        🚀- 44.0% ±  0.0%
  cache_references   50.6K  ± 27.1K     31.5K  …  146K           1 ( 6%)        🚀- 61.2% ± 36.1%
  cache_misses       9.04K  ± 3.07K     7.23K  … 20.9K           1 ( 6%)        🚀- 54.3% ± 52.9%
  branch_misses       920K  ±  103K      766K  … 1.16M           0 ( 0%)        💩+1772.7% ± 159.6%
```
