namespace db_victoriametrics;

import std;
import .internal.db_victoriametrics_core;

struct MetricStore {
    last_ts: i64 = -1,
    samples: i64 = 0,
    deduped: i64 = 0,
}

struct ImportReply {
    ok:       bool = false,
    rc:       i64  = 0,
    req_id:   i64  = 0,
    imported: i64  = 0,
    deduped:  i64  = 0,
}

inline fn victoriametrics_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid metric id or empty batch"; }
    return "out-of-order timestamp rejected";
}

inline fn import_series(ms: MetricStore&, req_id: i64, metric_id: i64, ts: const i64[:], count: i64) -> ImportReply {
    if req_id <= 0 || !db_victoriametrics_core::is_valid_metric(metric_id) || count <= 0 || count > ts.len {
        return ImportReply { ok: false, rc: 1, req_id: req_id, .. };
    }
    var prev_ts = ms.last_ts;
    var added: i64 = 0;
    var dups:  i64 = 0;
    for i in 0..count {
        if ts[i] < prev_ts {
            return ImportReply { ok: false, rc: 2, req_id: req_id, .. };
        }
        if ts[i] == prev_ts {
            dups += 1;
        } else {
            added += 1;
            prev_ts = ts[i];
        }
    }
    ms.last_ts = prev_ts;
    ms.samples += added;
    ms.deduped += dups;
    return ImportReply { ok: true, rc: 0, req_id: req_id, imported: added, deduped: dups };
}
