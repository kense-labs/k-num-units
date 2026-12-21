import std;
import num_units from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var k: i64 = 0;
    let units: i64[6] = [0, 2, 11, 12, 21, 99];
    let fams:  i64[6] = [0, 0, 1, 1, 2, -1];
    for si in 6 {
        for di in 6 {
            let su = units[si];
            let du = units[di];
            let want = fams[si] >= 0 && fams[di] >= 0 && fams[si] == fams[di];
            var c = num_units::UnitConversion { .. };
            let rc = num_units::convert_unit(5, su, du, c);
            var ok = true;
            if want {
                if rc != 0 { ok = false; }
                if su == du && (c.quotient != 5 || c.remainder_base != 0) { ok = false; }
            } else {
                if rc == 0 || c.quotient != 0 || c.remainder_base != 0 { ok = false; }
            }
            law(k, want, rc == 0, ok);
            k += 1;
        }
    }
    // Exercise is_compatible, to_base, add_quantities, compare_quantities, convert_unit_f64
    let compat = num_units::is_compatible(0, 3) && !num_units::is_compatible(0, 10);
    law(k, true, compat, compat);
    k += 1;
    var bv: i64 = 0;
    let rc_b = num_units::to_base(2, 22, bv);
    law(k, true, rc_b == 0, rc_b == 0 && bv == 120000);
    k += 1;
    var c2 = num_units::UnitConversion { .. };
    let rc_a = num_units::add_quantities(1, 3, 500, 2, 2, c2);
    law(k, true, rc_a == 0, rc_a == 0 && c2.quotient == 1500 && c2.remainder_base == 0);
    k += 1;
    var cmp: i64 = 0;
    let rc_cmp = num_units::compare_quantities(1, 3, 1000, 2, cmp);
    law(k, true, rc_cmp == 0, rc_cmp == 0 && cmp == 0);
    k += 1;
    var fv: f64 = 0.0;
    let rc_f = num_units::convert_unit_f64(1500.0, 2, 3, fv);
    law(k, true, rc_f == 0, rc_f == 0 && fv == 1.5);
}
