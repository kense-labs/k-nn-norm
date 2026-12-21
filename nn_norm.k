namespace nn_norm;

import std;
import math;
import .internal.nn_norm_core;

struct LayerNormOut {
    ok:       bool    = false,
    rc:       i64     = 0,
    n:        i64     = 0,
    out_mean: f64     = 0.0,
    data:     f64[16] = [0.0; 16],
}

inline fn norm_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid feature length (1..16) or non-positive eps";
}

inline fn normalize(x: const f64[:], gamma: f64, beta: f64, eps: f64) -> LayerNormOut {
    let n = x.len;
    if n < 1 || n > 16 || eps <= 0.0 {
        return LayerNormOut { ok: false, rc: 1, .. };
    }
    var m = 0.0;
    var v = 0.0;
    nn_norm_core::mean_and_var(x, n, m, v);
    let inv = 1.0 / sqrt(v + eps);
    var out = LayerNormOut { ok: true, rc: 0, n: n, .. };
    var om = 0.0;
    for i in 0..n {
        let y = gamma * ((x[i] - m) * inv) + beta;
        out.data[i] = y;
        om += y;
    }
    out.out_mean = om / (n * 1.0);
    return out;
}
