namespace distributed_crdt;

import std;
import .internal.distributed_crdt_core;

struct CrdtReport {
    ok:        bool = false,
    rc:        i64  = 0,
    net_value: i64  = 0,
}

inline fn crdt_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "negative CRDT counter component rejected";
}

inline fn merge_state(a_p: const i64[:], a_n: const i64[:], b_p: const i64[:], b_n: const i64[:], dst_p: i64[:], dst_n: i64[:]) -> CrdtReport {
    if a_p.len < 3 || a_n.len < 3 || b_p.len < 3 || b_n.len < 3 || dst_p.len < 3 || dst_n.len < 3 {
        return CrdtReport { ok: false, rc: 1, net_value: 0 };
    }
    var net: i64 = 0;
    for i in 0..3 {
        if a_p[i] < 0 || a_n[i] < 0 || b_p[i] < 0 || b_n[i] < 0 {
            return CrdtReport { ok: false, rc: 1, net_value: 0 };
        }
        dst_p[i] = distributed_crdt_core::max_u(a_p[i], b_p[i]);
        dst_n[i] = distributed_crdt_core::max_u(a_n[i], b_n[i]);
        net += dst_p[i] - dst_n[i];
    }
    return CrdtReport { ok: true, rc: 0, net_value: net };
}
