namespace num_units_core;
import std;

// Length: 0=mm(1), 1=cm(10), 2=m(1000), 3=km(1000000)
// Mass:   10=mg(1), 11=g(1000), 12=kg(1000000)
// Time:   20=ms(1), 21=s(1000), 22=min(60000)
inline fn unit_family(u: i64) -> i64 {
    if u >= 0 && u <= 3 { return 0; }
    if u >= 10 && u <= 12 { return 1; }
    if u >= 20 && u <= 22 { return 2; }
    return -1;
}

inline fn unit_factor(u: i64) -> i64 {
    var f: i64 = 0;
    if u == 0 || u == 10 || u == 20 { f = 1; }
    else if u == 1 { f = 10; }
    else if u == 2 || u == 11 || u == 21 { f = 1000; }
    else if u == 3 || u == 12 { f = 1000000; }
    else if u == 22 { f = 60000; }
    return f;
}
