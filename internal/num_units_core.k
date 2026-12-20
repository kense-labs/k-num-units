namespace num_units_core;
import std;

// Length: 0=mm(1), 1=cm(10), 2=m(1000), 3=km(1000000)
// Mass:   10=mg(1), 11=g(1000), 12=kg(1000000)
// Time:   20=ms(1), 21=s(1000), 22=min(60000)
fn unit_family(u: i64) -> i64 {
    if u >= 0 && u <= 3 { return 0; }
    if u >= 10 && u <= 12 { return 1; }
    if u >= 20 && u <= 22 { return 2; }
    return -1;
}

fn unit_factor(u: i64) -> i64 {
    if u == 0 { return 1; }
    if u == 1 { return 10; }
    if u == 2 { return 1000; }
    if u == 3 { return 1000000; }
    if u == 10 { return 1; }
    if u == 11 { return 1000; }
    if u == 12 { return 1000000; }
    if u == 20 { return 1; }
    if u == 21 { return 1000; }
    if u == 22 { return 60000; }
    return 0;
}
