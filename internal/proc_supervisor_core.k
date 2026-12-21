namespace proc_supervisor_core;
import std;

inline fn strategy_mask(strategy: i64, n_workers: i64, failed_idx: i64) -> i64 {
    if strategy == 0 {
        return 1 << failed_idx;
    }
    if strategy == 1 {
        return (1 << n_workers) - 1;
    }
    // rest_for_one: failed_idx .. n_workers-1
    var m: i64 = 0;
    for i in failed_idx..n_workers {
        m |= 1 << i;
    }
    return m;
}
