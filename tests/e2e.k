import std;
import id_snowflake from "..";
fn main() {
    var g = id_snowflake::Generator { epoch: 1000, node: 1023, .. }; var id = -1;
    for i in 4096 { assert(id_snowflake::next_id(g, 1000, id) == 0 && id == 4190208 + i); }
    assert(id_snowflake::snowflake_diagnostic(id_snowflake::next_id(g, 1000, id)) == "sequence exhausted" && id == 4194303);
    assert(id_snowflake::next_id(g, 1001, id) == 0 && g.sequence == 0 && id_snowflake::next_id(g, 1000, id) == 3 && g.last == 1001);
    var b = id_snowflake::Generator { epoch: 1000, node: 1023, .. }; var x = 0; assert(id_snowflake::next_id(b, 1001, x) == 0 && x == id);
    var p = id_snowflake::Parts { .. }; assert(id_snowflake::decode(9223372036854775807, 0, p) == 0 && p.millis == 2199023255551 && p.node == 1023 && p.sequence == 4095);
    assert(id_snowflake::decode(9223372036854775807, 9223372036854775807, p) == 2 && p.node == 1023);
    print("E2E OK");
}
