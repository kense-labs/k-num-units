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

inline fn is_compatible(u1: i64, u2: i64) -> bool {
    let f1 = num_units_core::unit_family(u1);
    let f2 = num_units_core::unit_family(u2);
    return f1 >= 0 && f1 == f2;
}

inline fn to_base(val: i64, unit: i64, out: i64&) -> i64 {
    out = 0;
    if num_units_core::unit_family(unit) < 0 { return 1; }
    out = val * num_units_core::unit_factor(unit);
    return 0;
}

inline fn add_quantities(v1: i64, u1: i64, v2: i64, u2: i64, dst_unit: i64, out: UnitConversion&) -> i64 {
    out = UnitConversion { .. };
    let f1 = num_units_core::unit_family(u1);
    let f2 = num_units_core::unit_family(u2);
    let fd = num_units_core::unit_family(dst_unit);
    if f1 < 0 || f2 < 0 || fd < 0 { return 1; }
    if f1 != f2 || f1 != fd { return 2; }
    let sum_base = v1 * num_units_core::unit_factor(u1) + v2 * num_units_core::unit_factor(u2);
    let f_dst = num_units_core::unit_factor(dst_unit);
    out = UnitConversion { quotient: sum_base / f_dst, remainder_base: sum_base % f_dst };
    return 0;
}

inline fn compare_quantities(v1: i64, u1: i64, v2: i64, u2: i64, out_cmp: i64&) -> i64 {
    out_cmp = 0;
    let f1 = num_units_core::unit_family(u1);
    let f2 = num_units_core::unit_family(u2);
    if f1 < 0 || f2 < 0 { return 1; }
    if f1 != f2 { return 2; }
    let b1 = v1 * num_units_core::unit_factor(u1);
    let b2 = v2 * num_units_core::unit_factor(u2);
    out_cmp = if b1 < b2 { -1 } else if b1 > b2 { 1 } else { 0 };
    return 0;
}

inline fn convert_unit_f64(val: f64, src_unit: i64, dst_unit: i64, out: f64&) -> i64 {
    out = 0.0;
    let f1 = num_units_core::unit_family(src_unit);
    let f2 = num_units_core::unit_family(dst_unit);
    if f1 < 0 || f2 < 0 { return 1; }
    if f1 != f2 { return 2; }
    let f_src = num_units_core::unit_factor(src_unit) as f64;
    let f_dst = num_units_core::unit_factor(dst_unit) as f64;
    out = (val * f_src) / f_dst;
    return 0;
}
