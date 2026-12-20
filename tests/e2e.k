import std;
import math;
import nn_norm from "..";

fn main() {
    let x = [1.0, 2.0, 3.0, 4.0];
    let r = nn_norm::normalize(x[..], 1.0, 2.0, 1.0e-8);
    assert(r.ok && abs(r.out_mean - 2.0) < 1.0e-11 && r.data[0] < r.data[3]);

    let bad = nn_norm::normalize(x[..], 1.0, 0.0, 0.0);
    assert(!bad.ok && bad.rc == 1);
    assert(nn_norm::norm_diagnostic(bad.rc) == "invalid feature length (1..16) or non-positive eps");
    print("E2E OK");
}
