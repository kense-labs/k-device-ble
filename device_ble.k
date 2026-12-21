namespace device_ble;

import std;
import .internal.device_ble_core;

struct BleLink {
    connected: bool = true,
    mtu:       i64  = 23,
}

struct GattDiscovery {
    ok:            bool = false,
    rc:            i64  = 0,
    service_count: i64  = 0,
}

inline fn ble_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "BLE link disconnected or ATT MTU below 23 bytes"; }
    return "no valid 16-bit GATT service UUIDs discovered";
}

inline fn discover_services(conn: const BleLink&, uuids: const i64[:]) -> GattDiscovery {
    if !conn.connected || conn.mtu < 23 {
        return GattDiscovery { ok: false, rc: 1, service_count: 0 };
    }
    let cnt = device_ble_core::count_nonzero(uuids);
    if cnt == 0 {
        return GattDiscovery { ok: false, rc: 2, service_count: 0 };
    }
    return GattDiscovery { ok: true, rc: 0, service_count: cnt };
}
