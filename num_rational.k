namespace num_rational;
import std;
struct Fraction { numerator: i64 = 0, denominator: i64 = 1 }
inline fn rational_diagnostic(rc: i64) -> const u8[:] { if rc == 0 { return "ok"; } if rc == 1 { return "zero denominator"; } return "reduced fraction outside i64"; }
inline fn magnitude(x: i64) -> u64 { if x >= 0 { return x as u64; } let a = -(x + 1); return (a as u64) + 1; }
inline fn gcd(a: u64, b: u64) -> u64 { var x = a; var y = b; while y != 0 { let r = x % y; x = y; y = r; } return x; }
inline fn reduce_fraction(n: i64, d: i64, out: Fraction&) -> i64 {
    if d == 0 { return 1; }
    let a = magnitude(n); let b = magnitude(d); let g = gcd(a, b);
    let numerator = a / g; let denominator = b / g; let negative = (n < 0) != (d < 0);
    let high: u64 = 9223372036854775807;
    if denominator > high || (numerator > high && !negative) { return 2; }
    var result = 0;
    if numerator > high { result = -9223372036854775807 - 1; }
    else { result = numerator as i64; if negative { result = -result; } }
    out.numerator = result; out.denominator = denominator as i64; return 0;
}
// Compare via continued fractions to avoid a cross-product overflow.
inline fn compare(a: Fraction, b: Fraction, out: i64&) -> bool {
    if a.denominator <= 0 || b.denominator <= 0 { return false; }
    var x = magnitude(a.numerator); var y = a.denominator as u64;
    var u = magnitude(b.numerator); var v = b.denominator as u64;
    var sign = if a.numerator < 0 { -1 } else { 1 };
    if (a.numerator < 0) != (b.numerator < 0) { out = sign; return true; }
    loop {
        let p = x / y; let q = u / v; if p != q { out = if p < q { -sign } else { sign }; return true; }
        let r = x % y; let s = u % v;
        if r == 0 || s == 0 { out = if r == s { 0 } else { if r == 0 { -sign } else { sign } }; return true; }
        x = y; y = r; u = v; v = s; sign = -sign;
    }
}
