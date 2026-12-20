import std;
import embedded_devicetree from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ts_arr: u8[4] = [12, 16, 20, 24];
    let os_arr: u8[3] = [12, 16, 20];
    for mag in 0..2 {
        for ti in 0..4 {
            for oi in 0..3 {
                let m0: u8 = if mag == 1 { 208 } else { 0 };
                let ts = ts_arr[ti];
                let os = os_arr[oi];
                let buf:  u8[20] = [m0, 13, 254, 237, 0, 0, 0, ts, 0, 0, 0, os, 0, 0, 0, 17, 1, 2, 3, 4];
                let ts_i: i64    = ts;
                let os_i: i64    = os;
                let exp = mag == 1 && ts_i >= 16 && ts_i <= 20 && os_i >= 16 && os_i <= ts_i;
                let r = embedded_devicetree::decode_tree(buf[..]);
                let post = if exp { r.rc == 0 && r.total_size == ts_i && r.off_struct == os_i } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
