namespace proc_supervisor;
import std;
import .internal.proc_supervisor_core;

struct Supervisor {
    // 0=one_for_one, 1=one_for_all, 2=rest_for_one
    strategy:     i64 = 0,
    workers:      i64 = 4,
    max_restarts: i64 = 3,
    restarts:     i64 = 0,
}

inline fn supervisor_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid strategy or worker index"; }
    return "restart budget exhausted";
}

inline fn reconcile(sup: Supervisor&, failed_idx: i64, restart_mask: i64&) -> i64 {
    restart_mask = 0;
    if sup.strategy < 0 || sup.strategy > 2 || sup.workers < 1 || sup.workers > 8 {
        return 1;
    }
    if failed_idx < 0 || failed_idx >= sup.workers {
        return 1;
    }
    if sup.restarts >= sup.max_restarts {
        return 2;
    }
    restart_mask = proc_supervisor_core::strategy_mask(sup.strategy, sup.workers, failed_idx);
    sup.restarts += 1;
    return 0;
}
