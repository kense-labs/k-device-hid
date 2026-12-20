import std;
import device_hid from "..";

fn main() {
    let d = device_hid::HidDevice { attached: true, gen: 2, report_len: 4 };
    let buf: u8[3] = [1, 10, 20];
    let r = device_hid::read_report(d, 2, buf[..]);
    assert(r.ok && r.report_id == 1 && r.bytes_read == 3 && r.short_read);

    let stale = device_hid::read_report(d, 1, buf[..]);
    assert(!stale.ok && stale.rc == 1);
    assert(device_hid::hid_diagnostic(stale.rc) == "HID device detached or stale handle");
    print("E2E OK");
}
