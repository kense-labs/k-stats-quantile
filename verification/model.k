import std;
import math;
import stats_quantile from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ps = [-0.1, 0.0, 0.25, 0.5, 1.0, 1.1];
    let xs = [8.0, 2.0, 6.0, 4.0];
    var empty: f64[>..] = [];
    for has_data in 0..2 {
        for pi in 0..6 {
            let p = ps[pi];
            let res = if has_data == 1 { stats_quantile::quantile(xs[..], p) } else { stats_quantile::quantile(empty[..], p) };
            let exp = has_data == 1 && p >= 0.0 && p <= 1.0;
            let post = if exp {
                res.rc == 0 && res.count == 4 && res.value >= res.min_v && res.value <= res.max_v && abs(res.value - (2.0 + 6.0 * p)) < 1.0e-12
            } else {
                res.rc > 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
