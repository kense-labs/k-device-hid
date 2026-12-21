namespace device_hid_core;

import std;

inline fn _k_at(b: const u8[:], i: i64) -> u8 {
    return if i >= 0 && i < b.len { b[i] } else { 0 };
}
inline fn report_len_ok(got: i64, want: i64) -> bool {
    return got > 0 && got <= want;
}
