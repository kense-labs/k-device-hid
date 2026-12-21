namespace device_hid;

import std;
import .internal.device_hid_core;

struct HidDevice {
    attached:   bool = true,
    gen:        i64  = 1,
    report_len: i64  = 8,
}

struct HidReport {
    ok:         bool = false,
    rc:         i64  = 0,
    report_id:  i64  = 0,
    bytes_read: i64  = 0,
    short_read: bool = false,
}

inline fn hid_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "HID device detached or stale handle"; }
    return "empty or oversized HID report payload";
}

inline fn read_report(d: const HidDevice&, handle_gen: i64, raw: const u8[:]) -> HidReport {
    if !d.attached || d.gen != handle_gen {
        return HidReport { ok: false, rc: 1, .. };
    }
    if !device_hid_core::report_len_ok(raw.len, d.report_len) {
        return HidReport { ok: false, rc: 2, .. };
    }
    let rid: i64 = device_hid_core::_k_at(raw[..], 0);
    return HidReport {
        ok:         true,
        rc:         0,
        report_id:  rid,
        bytes_read: raw.len,
        short_read: raw.len < d.report_len,
    };
}
