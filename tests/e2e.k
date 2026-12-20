import std;
import proc_supervisor from "..";

fn main() {
    var mask: i64 = 0;
    // 01: one_for_one, one_for_all, rest_for_one masks on 4 workers
    var s0 = proc_supervisor::Supervisor { strategy: 0, workers: 4, max_restarts: 2, restarts: 0 };
    assert(proc_supervisor::reconcile(s0, 1, mask) == 0 && mask == 2);
    var s1 = proc_supervisor::Supervisor { strategy: 1, workers: 4, max_restarts: 2, restarts: 0 };
    assert(proc_supervisor::reconcile(s1, 1, mask) == 0 && mask == 15);
    var s2 = proc_supervisor::Supervisor { strategy: 2, workers: 4, max_restarts: 1, restarts: 0 };
    assert(proc_supervisor::reconcile(s2, 1, mask) == 0 && mask == 14);

    // 02: budget exhausted rejected cleanly
    let rc_ex = proc_supervisor::reconcile(s2, 1, mask);
    assert(rc_ex == 2 && mask == 0 && proc_supervisor::supervisor_diagnostic(rc_ex) == "restart budget exhausted");

    // 03: out-of-range worker index rejected
    assert(proc_supervisor::reconcile(s0, 4, mask) == 1);

    // 04: invalid strategy diagnostic
    var s_bad = proc_supervisor::Supervisor { strategy: 9, workers: 4, max_restarts: 1, restarts: 0 };
    let rc_bad = proc_supervisor::reconcile(s_bad, 0, mask);
    assert(rc_bad == 1 && proc_supervisor::supervisor_diagnostic(rc_bad) == "invalid strategy or worker index");
    assert(proc_supervisor::supervisor_diagnostic(0) == "ok");
    print("E2E OK");
}
