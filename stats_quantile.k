namespace stats_quantile;

import std;
import math;
import .internal.stats_quantile_core;

struct QuantileResult {
    ok:    bool = false,
    rc:    i64  = 0,
    count: i64  = 0,
    value: f64  = 0.0,
    min_v: f64  = 0.0,
    max_v: f64  = 0.0,
}

inline fn quantile_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "probability p out of [0, 1]"; }
    if rc == 2 { return "no valid finite observations"; }
    return "sample count exceeds 64";
}

inline fn quantile(xs: const f64[:], p: f64) -> QuantileResult {
    if p < 0.0 || p > 1.0 {
        return QuantileResult { ok: false, rc: 1, .. };
    }
    var buf: f64[64] = [0.0; 64];
    var n:   i64     = 0;
    for i in 0..xs.len {
        let x = xs[i];
        if is_nan(x) { continue; }
        if !is_finite(x) { return QuantileResult { ok: false, rc: 2, .. }; }
        if n >= 64 { return QuantileResult { ok: false, rc: 3, .. }; }
        buf[n] = x;
        n += 1;
    }
    if n < 1 {
        return QuantileResult { ok: false, rc: 2, .. };
    }
    stats_quantile_core::sort_f64(buf, n);
    let pos = p * ((n - 1) * 1.0);
    var lo: i64 = 0;
    while (lo + 1) < n && ((lo + 1) * 1.0) <= pos { lo += 1; }
    let hi = if lo + 1 < n { lo + 1 } else { lo };
    let frac = pos - (lo * 1.0);
    let blo = buf[lo & 63];
    let val = blo + frac * (buf[hi & 63] - blo);
    return QuantileResult { ok: true, rc: 0, count: n, value: val, min_v: buf[0], max_v: buf[(n - 1) & 63] };
}
