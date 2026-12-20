import std;
import db_victoriametrics from "..";

fn main() {
    var ms = db_victoriametrics::MetricStore { .. };
    let ts: i64[3] = [10, 10, 20];
    let r = db_victoriametrics::import_series(ms, 1, 42, ts[..], 3);
    assert(r.ok && r.imported == 2 && r.deduped == 1 && ms.last_ts == 20);

    let ooo: i64[2] = [25, 19];
    let bad = db_victoriametrics::import_series(ms, 2, 42, ooo[..], 2);
    assert(!bad.ok && bad.rc == 2 && bad.req_id == 2 && ms.last_ts == 20);
    assert(db_victoriametrics::victoriametrics_diagnostic(bad.rc) == "out-of-order timestamp rejected");
    // edge coverage
    let inv = db_victoriametrics::import_series(ms, 0, 42, ts[..], 3);
    assert(!inv.ok && inv.rc == 1 && db_victoriametrics::victoriametrics_diagnostic(inv.rc) == "invalid metric id or empty batch");
    print("E2E OK");
}
