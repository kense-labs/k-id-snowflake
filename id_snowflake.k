namespace id_snowflake;
import std;
// Application-defined nonnegative epoch, 41 elapsed millisecond bits, 10 node bits, 12 sequence bits.
struct Generator { epoch: i64, node: i64, last: i64 = -1, sequence: i64 = 0 }
struct Parts { millis: i64 = 0, node: i64 = 0, sequence: i64 = 0 }
inline fn snowflake_diagnostic(rc: i64) -> const u8[:] { if rc == 0 { return "ok"; } if rc == 1 { return "invalid node or state"; } if rc == 2 { return "time outside epoch"; } if rc == 3 { return "clock moved backward"; } return "sequence exhausted"; }
inline fn next_id(g: Generator&, millis: i64, out: i64&) -> i64 {
    if g.node < 0 || g.node > 1023 || g.epoch < 0 || g.last < -1 || g.sequence < 0 || g.sequence > 4095 { return 1; }
    if millis < g.epoch || millis - g.epoch > 2199023255551 { return 2; }
    if millis < g.last { return 3; }
    var seq = 0; if millis == g.last { if g.sequence == 4095 { return 4; } seq = g.sequence + 1; }
    let id = ((millis - g.epoch) << 22) | (g.node << 12) | seq;
    g.last = millis; g.sequence = seq; out = id; return 0;
}
inline fn decode(id: i64, epoch: i64, out: Parts&) -> i64 {
    if id < 0 || epoch < 0 || epoch > 9223372036854775807 - (id >> 22) { return 2; }
    out.millis = epoch + (id >> 22); out.node = (id >> 12) & 1023; out.sequence = id & 4095; return 0;
}
