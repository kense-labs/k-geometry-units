import std;
import geometry_units from "..";

fn main() {
    // 10 inches -> 254 mm
    let r = geometry_units::convert_units(10, 4, 1);
    assert(r.ok && r.value_out == 254 && r.micrometers == 254000);

    // 1 foot -> 12 inches
    let f = geometry_units::convert_units(1, 5, 4);
    assert(f.ok && f.value_out == 12);

    let bad = geometry_units::convert_units(-5, 1, 2);
    assert(!bad.ok && bad.rc == 1);
    assert(geometry_units::units_diagnostic(bad.rc) == "negative_engineering_length");
    print("E2E OK");
}
