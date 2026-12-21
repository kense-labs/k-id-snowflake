namespace id_snowflake;
import std;

// Application-defined nonnegative epoch, 41 elapsed millisecond bits, 10 node bits, 12 sequence bits.
struct Generator { epoch: i64, node: i64, last: i64 = -1, sequence: i64 = 0 }
struct Parts { millis: i64 = 0, node: i64 = 0, sequence: i64 = 0 }

inline fn snowflake_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid node or state"; }
    if rc == 2 { return "time outside epoch"; }
    if rc == 3 { return "clock moved backward"; }
    return "sequence exhausted";
}

inline fn next_id(g: Generator&, millis: i64, out: i64&) -> i64 {
    if g.node < 0 || g.node > 1023 || g.epoch < 0 || g.last < -1 || g.sequence < 0 || g.sequence > 4095 { return 1; }
    if millis < g.epoch || millis - g.epoch > 2199023255551 { return 2; }
    if millis < g.last { return 3; }
    var seq = 0;
    if millis == g.last {
        if g.sequence == 4095 { return 4; }
        seq = g.sequence + 1;
    }
    let id = ((millis - g.epoch) << 22) | (g.node << 12) | seq;
    g.last = millis;
    g.sequence = seq;
    out = id;
    return 0;
}

inline fn compose(epoch: i64, millis: i64, node: i64, sequence: i64, out: i64&) -> i64 {
    if node < 0 || node > 1023 || epoch < 0 || sequence < 0 || sequence > 4095 { return 1; }
    if millis < epoch || millis - epoch > 2199023255551 { return 2; }
    out = ((millis - epoch) << 22) | (node << 12) | sequence;
    return 0;
}

inline fn decode(id: i64, epoch: i64, out: Parts&) -> i64 {
    if id < 0 || epoch < 0 || epoch > 9223372036854775807 - (id >> 22) { return 2; }
    out.millis = epoch + (id >> 22);
    out.node = (id >> 12) & 1023;
    out.sequence = id & 4095;
    return 0;
}

inline fn timestamp_ms(id: i64, epoch: i64) -> i64 {
    if id < 0 || epoch < 0 || epoch > 9223372036854775807 - (id >> 22) { return -1; }
    return epoch + (id >> 22);
}

inline fn node_id(id: i64) -> i64 {
    if id < 0 { return -1; }
    return (id >> 12) & 1023;
}

inline fn sequence_num(id: i64) -> i64 {
    if id < 0 { return -1; }
    return id & 4095;
}

inline fn format_dec(id: i64, out: u8[>..]&) -> bool {
    if id < 0 { return false; }
    var buf: u8[20] = [0; 20];
    var pos = 20;
    var v = id;
    if v == 0 {
        pos -= 1;
        buf[pos] = '0';
    } else {
        while v > 0 {
            pos -= 1;
            buf[pos] = ('0' + (v % 10)) as! u8;
            v = v / 10;
        }
    }
    out.append(buf[pos..20]);
    return true;
}

inline fn parse_dec(src: const u8[:], out: i64&) -> bool {
    if src.len == 0 || src.len > 19 { return false; }
    var v: i64 = 0;
    for c in src {
        if c < '0' || c > '9' { return false; }
        let d = (c - '0') as i64;
        if v > (9223372036854775807 - d) / 10 { return false; }
        v = v * 10 + d;
    }
    out = v;
    return true;
}
