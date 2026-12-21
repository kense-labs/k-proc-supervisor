import std;
import proc_supervisor from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    for strat in 0..3 {
        for used in 0..3 {
            for fidx in -1..4 {
                var sup = proc_supervisor::Supervisor { strategy: strat, workers: 3, max_restarts: 2, restarts: used };
                let want = fidx >= 0 && fidx < 3 && used < 2;
                var mask: i64 = -1;
                let rc = proc_supervisor::reconcile(sup, fidx, mask);
                var ok = true;
                if want {
                    let exp_m = if strat == 0 { 1 << fidx } else { if strat == 1 { 7 } else { 7 - ((1 << fidx) - 1) } };
                    if rc != 0 || mask != exp_m || sup.restarts != used + 1 { ok = false; }
                } else {
                    if rc == 0 || mask != 0 || sup.restarts != used { ok = false; }
                }
                law(k, want, rc == 0, ok);
                k += 1;
            }
        }
    }
    var sup = proc_supervisor::Supervisor { strategy: 2, workers: 4, max_restarts: 1, restarts: 0 };
    var mask: i64 = 0;
    let rc = proc_supervisor::reconcile(sup, 1, mask);
    law(k, true, rc == 0 && proc_supervisor::is_exhausted(sup), proc_supervisor::affected_count(mask) == 3 && proc_supervisor::worker_in_mask(mask, 2)); k += 1;
    proc_supervisor::reset_restarts(sup);
    law(k, true, !proc_supervisor::is_exhausted(sup), proc_supervisor::remaining_restarts(sup) == 1); k += 1;
}
