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
    print("E2E OK");
}
