namespace stats_quantile_core;

import std;

inline fn sort_f64(arr: f64[64]&, n: i64) {
    for i in 1..n {
        let key = arr[i & 63];
        var j = i - 1;
        while j >= 0 && arr[j & 63] > key {
            arr[(j + 1) & 63] = arr[j & 63];
            j -= 1;
        }
        arr[(j + 1) & 63] = key;
    }
}
