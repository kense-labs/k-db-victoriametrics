namespace db_victoriametrics_core;

import std;

inline fn is_valid_metric(id: i64) -> bool {
    return id > 0 && id <= 10000;
}
