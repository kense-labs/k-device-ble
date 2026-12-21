namespace device_ble_core;

import std;

inline fn count_nonzero(uuids: const i64[:]) -> i64 {
    var n: i64 = 0;
    for i in 0..uuids.len {
        if uuids[i] > 0 && uuids[i] <= 65535 { n += 1; }
    }
    return n;
}
