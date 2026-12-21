namespace embedded_devicetree_core;

import std;

inline fn u32_be(b: const u8[:], pos: i64) -> i64 {
    let b0: i64 = b[pos];
    let b1: i64 = b[pos + 1];
    let b2: i64 = b[pos + 2];
    let b3: i64 = b[pos + 3];
    return b0 * 16777216 + b1 * 65536 + b2 * 256 + b3;
}
