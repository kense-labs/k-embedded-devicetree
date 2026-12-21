namespace embedded_devicetree;

import std;
import .internal.embedded_devicetree_core;

struct FdtHeader {
    ok:         bool = false,
    rc:         i64  = 0,
    total_size: i64  = 0,
    off_struct: i64  = 0,
    version:    i64  = 0,
}

inline fn devicetree_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid FDT magic (expected 0xD00DFEED)"; }
    return "FDT totalsize or struct offset out of bounds";
}

// Compact FDT header: [magic(4), totalsize(4), off_dt_struct(4), version(4), payload...]
inline fn decode_tree(b: const u8[:]) -> FdtHeader {
    if b.len < 16 || b[0] != 208 || b[1] != 13 || b[2] != 254 || b[3] != 237 {
        return FdtHeader { ok: false, rc: 1, .. };
    }
    let total_size = embedded_devicetree_core::u32_be(b, 4);
    let off_struct = embedded_devicetree_core::u32_be(b, 8);
    let ver = embedded_devicetree_core::u32_be(b, 12);
    if total_size < 16 || total_size > b.len || off_struct < 16 || off_struct > total_size {
        return FdtHeader { ok: false, rc: 2, .. };
    }
    return FdtHeader { ok: true, rc: 0, total_size: total_size, off_struct: off_struct, version: ver };
}
