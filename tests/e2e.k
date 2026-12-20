import std;
import math;
import stats_quantile from "..";

fn main() {
    let xs = [40.0, 10.0, 30.0, 20.0];
    let med = stats_quantile::quantile(xs[..], 0.5);
    assert(med.ok && med.count == 4 && abs(med.value - 25.0) < 1.0e-12);
    let q100 = stats_quantile::quantile(xs[..], 1.0);
    assert(q100.ok && abs(q100.value - 40.0) < 1.0e-12);

    let bad = stats_quantile::quantile(xs[..], 1.2);
    assert(!bad.ok && bad.rc == 1);
    assert(stats_quantile::quantile_diagnostic(bad.rc) == "probability p out of [0, 1]");

    let all_nan = [sqrt(-1.0)];
    let bad_empty = stats_quantile::quantile(all_nan[..], 0.5);
    assert(!bad_empty.ok && bad_empty.rc == 2);
    assert(stats_quantile::quantile_diagnostic(0) == "ok");
    assert(stats_quantile::quantile_diagnostic(2) == "no valid finite observations");
    assert(stats_quantile::quantile_diagnostic(3) == "sample count exceeds 64");
    print("E2E OK");
}
