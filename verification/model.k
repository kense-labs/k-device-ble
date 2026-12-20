import std;
import device_ble from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let mtus = [16, 22, 23, 247];
    let good = [6144, 6159];
    let bad = [0, 70000];
    for c in 0..2 {
        for mi in 0..4 {
            for has_g in 0..2 {
                let link = device_ble::BleLink { connected: c == 1, mtu: mtus[mi] };
                let exp = c == 1 && mtus[mi] >= 23 && has_g == 1;
                let r = if has_g == 1 {
                    device_ble::discover_services(link, good[..])
                } else {
                    device_ble::discover_services(link, bad[..])
                };
                let post = if exp { r.rc == 0 && r.service_count == 2 } else { r.rc > 0 && r.service_count == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
