import std;
import device_hid from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let b0: u8[0] = [];
    let b2: u8[2] = [5, 1];
    let b4: u8[4] = [7, 1, 2, 3];
    for att in 0..2 {
        for hgen in 1..3 {
            for bi in 0..3 {
                let d = device_hid::HidDevice { attached: att == 1, gen: 2, report_len: 4 };
                let r = if bi == 0 {
                    device_hid::read_report(d, hgen, b0[..])
                } else if bi == 1 {
                    device_hid::read_report(d, hgen, b2[..])
                } else {
                    device_hid::read_report(d, hgen, b4[..])
                };
                let exp = att == 1 && hgen == 2 && bi > 0;
                let want_short = bi == 1;
                let post = if exp { r.rc == 0 && r.short_read == want_short } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
