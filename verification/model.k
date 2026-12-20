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
}
