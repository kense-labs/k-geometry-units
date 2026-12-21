namespace geometry_units;

import std;
import .internal.geometry_units_core;

struct UnitConversion {
    ok:          bool = false,
    rc:          i64  = 0,
    value_out:   i64  = 0,
    micrometers: i64  = 0,
}

inline fn units_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "negative_engineering_length"; }
    return "unknown_unit_code";
}

inline fn unit_scale_um(u: i64) -> i64 {
    if u == 1 { return 1000; }    // mm
    if u == 2 { return 10000; }   // cm
    if u == 3 { return 1000000; } // m
    if u == 4 { return 25400; }   // inch
    if u == 5 { return 304800; }  // foot
    return 0;
}

inline fn convert_units(val: i64, from_u: i64, to_u: i64) -> UnitConversion {
    if val < 0 {
        return UnitConversion { ok: false, rc: 1, .. };
    }
    let sf = unit_scale_um(from_u);
    let st = unit_scale_um(to_u);
    if sf == 0 || st == 0 {
        return UnitConversion { ok: false, rc: 2, .. };
    }
    let um = val * sf;
    let out = geometry_units_core::round_div(um, st);
    return UnitConversion { ok: true, rc: 0, value_out: out, micrometers: um };
}
