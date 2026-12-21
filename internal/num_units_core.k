namespace num_units_core;
import std;

// Length: 0=mm(1), 1=cm(10), 2=m(1000), 3=km(1000000)
// Mass:   10=mg(1), 11=g(1000), 12=kg(1000000)
// Time:   20=ms(1), 21=s(1000), 22=min(60000)
let FAMILY_LUT: i8[24] = [
    0, 0, 0, 0, -1, -1, -1, -1, -1, -1,
    1, 1, 1, -1, -1, -1, -1, -1, -1, -1,
    2, 2, 2, -1
];

let FACTOR_LUT: i64[24] = [
    1, 10, 1000, 1000000, 0, 0, 0, 0, 0, 0,
    1, 1000, 1000000, 0, 0, 0, 0, 0, 0, 0,
    1, 1000, 60000, 0
];

inline fn unit_family(u: i64) -> i64 {
    if u < 0 || u >= 24 { return -1; }
    return FAMILY_LUT[u] as i64;
}

inline fn unit_factor(u: i64) -> i64 {
    if u < 0 || u >= 24 { return 0; }
    return FACTOR_LUT[u];
}
