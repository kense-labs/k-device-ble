import std;
import device_ble from "..";

fn main() {
    let link = device_ble::BleLink { connected: true, mtu: 247 };
    let svcs = [6144, 6159]; // 0x1800, 0x180F
    let r = device_ble::discover_services(link, svcs[..]);
    assert(r.ok && r.service_count == 2);

    let low_mtu = device_ble::BleLink { connected: true, mtu: 20 };
    let bad = device_ble::discover_services(low_mtu, svcs[..]);
    assert(!bad.ok && bad.rc == 1);
    assert(device_ble::ble_diagnostic(bad.rc) == "BLE link disconnected or ATT MTU below 23 bytes");
    print("E2E OK");
}
