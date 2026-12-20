namespace stats_quantile_core;

import std;

fn sort_f64(arr: f64[:], n: i64) {
    for i in 0..n {
        for j in (i + 1)..n {
            if arr[j] < arr[i] {
                let t = arr[i]; arr[i] = arr[j]; arr[j] = t;
            }
        }
    }
}
