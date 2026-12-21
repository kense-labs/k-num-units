namespace num_units;
import std;
import .internal.num_units_core;

struct UnitConversion {
    quotient:       i64 = 0,
    remainder_base: i64 = 0,
}

inline fn units_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unknown unit code"; }
    return "incompatible physical dimensions";
}

inline fn convert_unit(val: i64, src_unit: i64, dst_unit: i64, out: UnitConversion&) -> i64 {
    out = UnitConversion { .. };
    let fam_src = num_units_core::unit_family(src_unit);
    let fam_dst = num_units_core::unit_family(dst_unit);
    if fam_src < 0 || fam_dst < 0 {
        return 1;
    }
    if fam_src != fam_dst {
        return 2;
    }
    let f_src = num_units_core::unit_factor(src_unit);
    let f_dst = num_units_core::unit_factor(dst_unit);
    let base_val = val * f_src;
    out = UnitConversion { quotient: base_val / f_dst, remainder_base: base_val % f_dst };
    return 0;
}
