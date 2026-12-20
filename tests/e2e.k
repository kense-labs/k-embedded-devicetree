import std;
import embedded_devicetree from "..";

fn main() {
    let dtb: u8[20] = [208, 13, 254, 237, 0, 0, 0, 20, 0, 0, 0, 16, 0, 0, 0, 17, 0, 0, 0, 9];
    let r = embedded_devicetree::decode_tree(dtb[..]);
    assert(r.ok && r.total_size == 20 && r.off_struct == 16 && r.version == 17);

    let trunc: u8[20] = [208, 13, 254, 237, 0, 0, 0, 40, 0, 0, 0, 16, 0, 0, 0, 17, 0, 0, 0, 9];
    let bad = embedded_devicetree::decode_tree(trunc[..]);
    assert(!bad.ok && bad.rc == 2);
    assert(embedded_devicetree::devicetree_diagnostic(bad.rc) == "FDT totalsize or struct offset out of bounds");
    let bad_m: u8[4] = [0, 0, 0, 0];
    let e1 = embedded_devicetree::decode_tree(bad_m[..]);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
