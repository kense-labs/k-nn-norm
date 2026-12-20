import std;
import math;
import nn_norm from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ns = [0, 2, 4, 16];
    let epss = [0.0, 1.0e-5];
    for ni in 0..4 {
        let n = ns[ni];
        var x: f64[>..] = [];
        for i in 0..n { x.push((i + 1) * 1.0); }
        for ei in 0..2 {
            let res = nn_norm::normalize(x[..], 1.0, 0.5, epss[ei]);
            let expected = n >= 1 && n <= 16 && epss[ei] > 0.0;
            let post = if expected {
                res.rc == 0 && abs(res.out_mean - 0.5) < 1.0e-10
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
