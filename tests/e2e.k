import std;
import num_units from "..";

fn main() {
    var c = num_units::UnitConversion { .. };
    // 01: 2500 m -> 2 km + 500000 mm remainder; 3 min -> 180 s
    assert(num_units::convert_unit(2500, 2, 3, c) == 0 && c.quotient == 2 && c.remainder_base == 500000);
    assert(num_units::convert_unit(3, 22, 21, c) == 0 && c.quotient == 180 && c.remainder_base == 0);

    // 02: incompatible dimensions (m -> kg) rejected
    let rc_dim = num_units::convert_unit(10, 2, 12, c);
    assert(rc_dim == 2 && num_units::units_diagnostic(rc_dim) == "incompatible physical dimensions");

    // 03: unknown unit rejected
    let rc_u = num_units::convert_unit(10, 99, 2, c);
    assert(rc_u == 1 && num_units::units_diagnostic(rc_u) == "unknown unit code");

    // 04: cm -> mm and kg -> g conversions & ok diagnostic
    assert(num_units::convert_unit(5, 1, 0, c) == 0 && c.quotient == 50 && c.remainder_base == 0);
    assert(num_units::convert_unit(2, 12, 11, c) == 0 && c.quotient == 2000 && c.remainder_base == 0);
    assert(num_units::units_diagnostic(0) == "ok");

    // 05: is_compatible, to_base, add_quantities, compare_quantities, convert_unit_f64
    assert(num_units::is_compatible(0, 3) && !num_units::is_compatible(0, 10) && !num_units::is_compatible(99, 99));
    var bv: i64 = 0;
    assert(num_units::to_base(3, 2, bv) == 0 && bv == 3000);
    assert(num_units::add_quantities(1, 3, 500, 2, 2, c) == 0 && c.quotient == 1500 && c.remainder_base == 0);
    var cmp: i64 = 0;
    assert(num_units::compare_quantities(1, 3, 1000, 2, cmp) == 0 && cmp == 0);
    assert(num_units::compare_quantities(999, 2, 1, 3, cmp) == 0 && cmp == -1);
    var fv: f64 = 0.0;
    assert(num_units::convert_unit_f64(1500.0, 2, 3, fv) == 0 && fv == 1.5);
    print("E2E OK");
}
