import std;
import distributed_crdt from "..";

fn main() {
    let ap: i64[3] = [3, 1, 0]; let an: i64[3] = [1, 0, 0];
    let bp: i64[3] = [1, 4, 2]; let bn: i64[3] = [0, 2, 0];
    var dp: i64[3] = [0; 3]; var dn: i64[3] = [0; 3];
    let r1 = distributed_crdt::merge_state(ap[..], an[..], bp[..], bn[..], dp[..], dn[..]);
    assert(r1.ok && r1.net_value == 6);
    // Idempotent replay with bp/bn
    var dp2: i64[3] = [0; 3]; var dn2: i64[3] = [0; 3];
    let r2 = distributed_crdt::merge_state(dp[..], dn[..], bp[..], bn[..], dp2[..], dn2[..]);
    assert(r2.ok && r2.net_value == 6);

    let neg: i64[3] = [-1, 0, 0];
    let bad = distributed_crdt::merge_state(neg[..], an[..], bp[..], bn[..], dp[..], dn[..]);
    assert(!bad.ok && bad.rc == 1);
    assert(distributed_crdt::crdt_diagnostic(bad.rc) == "negative CRDT counter component rejected");
    // edge coverage
    let short_a: i64[2] = [1, 2];
    let inv = distributed_crdt::merge_state(short_a[..], an[..], bp[..], bn[..], dp[..], dn[..]);
    assert(!inv.ok && inv.rc == 1);
    print("E2E OK");
}
