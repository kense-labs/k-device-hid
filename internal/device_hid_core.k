namespace device_hid_core;

import std;

fn report_len_ok(got: i64, want: i64) -> bool {
    return got > 0 && got <= want;
}
