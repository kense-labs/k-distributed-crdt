namespace distributed_crdt_core;

import std;

inline fn max_u(a: i64, b: i64) -> i64 {
    return if a > b { a } else { b };
}
