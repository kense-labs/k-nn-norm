namespace nn_norm_core;

import std;
import math;

inline fn mean_and_var(x: const f64[:], n: i64, out_m: f64&, out_v: f64&) {
    var m = 0.0;
    for i in 0..n { m += x[i]; }
    m /= (n * 1.0);
    var v = 0.0;
    for i in 0..n { let d = x[i] - m; v += d * d; }
    out_m = m;
    out_v = v / (n * 1.0);
}
