import std;
import id_snowflake from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let nodes = [-1, 0, 1, 511, 1023, 1024]; let times = [99, 100, 101, 102, 103, 2199023255651, 2199023255652]; let seqs = [0, 1, 4094, 4095]; var k = 0;
    for node in nodes { for j in times.len { for seq in seqs {
        var g = id_snowflake::Generator { epoch: 100, node: node, last: 102, sequence: seq }; var x = -1;
        let rc = id_snowflake::next_id(g, times[j], x); let valid = node != -1 && node != 1024;
        let want = valid && (j == 4 || j == 5 || (j == 3 && seq != 4095));
        let failure = if !valid { 1 } else { if j == 0 || j == 6 { 2 } else { if j < 3 { 3 } else { 4 } } };
        var ok = rc == failure && g.sequence == seq && g.last == 102 && x == -1;
        if want {
            let next = if j == 3 { seq + 1 } else { 0 }; let expected = (times[j] - 100) * 4194304 + node * 4096 + next;
            var p = id_snowflake::Parts { .. }; ok = x == expected && g.sequence == next && g.last == times[j] && id_snowflake::decode(x, 100, p) == 0 && p.node == node && p.millis == times[j] && p.sequence == next;
        }
        law(k, want, rc == 0, ok); k += 1;
    } } }
}
