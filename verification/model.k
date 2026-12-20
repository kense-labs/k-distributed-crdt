import std;
import distributed_crdt from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for a0 in -1..3 {
        for b0 in 1..3 {
            for a1 in 0..2 {
                if a0 == -1 && a1 > 0 { continue; }
                let ap: i64[3] = [a0, a1, 0]; let an: i64[3] = [0, 1, 0];
                let bp: i64[3] = [b0, 1, 0]; let bn: i64[3] = [1, 0, 0];
                var dp:     i64[3] = [0; 3]; var dn: i64[3] = [0; 3];
                var dp_rep: i64[3] = [0; 3]; var dn_rep: i64[3] = [0; 3];
                let exp = a0 >= 0;
                let m0 = if a0 > b0 { a0 } else { b0 };
                let m1 = if a1 > 1 { a1 } else { 1 };
                let wnet = (m0 + m1) - 2;
                let r = distributed_crdt::merge_state(ap[..], an[..], bp[..], bn[..], dp[..], dn[..]);
                let rep = if exp { distributed_crdt::merge_state(dp[..], dn[..], bp[..], bn[..], dp_rep[..], dn_rep[..]) } else { r };
                let post = if exp { r.rc == 0 && r.net_value == wnet && rep.net_value == wnet } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
