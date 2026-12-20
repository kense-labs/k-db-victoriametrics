import std;
import db_victoriametrics from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for t0 in 1..4 {
        for t1 in 1..4 {
            for mid in 0..2 {
                var ms = db_victoriametrics::MetricStore { last_ts: 2, samples: 1, deduped: 0 };
                let ts: i64[2] = [t0, t1];
                let exp = mid == 1 && t0 >= 2 && t1 >= t0;
                var add: i64 = 0;
                var dup: i64 = 0;
                if exp {
                    if t0 == 2 { dup += 1; } else { add += 1; }
                    if t1 == t0 { dup += 1; } else { add += 1; }
                }
                let r = db_victoriametrics::import_series(ms, 8, mid, ts[..], 2);
                let post = if exp {
                    r.rc == 0 && r.imported == add && r.deduped == dup && ms.last_ts == t1
                } else {
                    r.rc > 0 && ms.last_ts == 2 && ms.samples == 1 && r.req_id == 8
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
