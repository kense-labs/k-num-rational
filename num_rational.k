namespace num_rational;
import std;

struct Fraction { numerator: i64 = 0, denominator: i64 = 1 }

inline fn rational_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "zero denominator"; }
    return "reduced fraction outside i64";
}

inline fn magnitude(x: i64) -> u64 {
    if x >= 0 { return x as! u64; }
    return 0 - (x as! u64);
}

inline fn gcd(a: u64, b: u64) -> u64 {
    var x = a; var y = b;
    while y != 0 { let r = x % y; x = y; y = r; }
    return x;
}

inline fn checked_mul_i64(a: i64, b: i64, out: i64&) -> bool {
    if a >= -3037000499 && a <= 3037000499 && b >= -3037000499 && b <= 3037000499 { out = a * b; return true; }
    let hi = 9223372036854775807; let lo = -hi - 1;
    if a > 0 && (b > hi / a || b < lo / a) { return false; }
    if a < 0 && ((b > 0 && a < lo / b) || (b < 0 && a < hi / b)) { return false; }
    out = a * b; return true;
}

inline fn checked_add_i64(a: i64, b: i64, out: i64&) -> bool {
    let hi = 9223372036854775807; let lo = -hi - 1;
    if (b > 0 && a > hi - b) || (b < 0 && a < lo - b) { return false; }
    out = a + b; return true;
}

inline fn reduce_fraction(n: i64, d: i64, out: Fraction&) -> i64 {
    if d == 0 { return 1; }
    let a = magnitude(n); let b = magnitude(d); let g = gcd(a, b);
    let numerator = a / g; let denominator = b / g; let negative = (n < 0) != (d < 0);
    let high: u64 = 9223372036854775807;
    if denominator > high || (numerator > high && !negative) { return 2; }
    var result: i64 = 0;
    if numerator > high { result = -9223372036854775807 - 1; }
    else { result = numerator as! i64; if negative { result = -result; } }
    out.numerator = result; out.denominator = denominator as! i64; return 0;
}

// Compare via continued fractions to avoid a cross-product overflow.
inline fn compare(a: Fraction, b: Fraction, out: i64&) -> bool {
    if a.denominator <= 0 || b.denominator <= 0 { return false; }
    var x = magnitude(a.numerator); var y = a.denominator as! u64;
    var u = magnitude(b.numerator); var v = b.denominator as! u64;
    var sign = if a.numerator < 0 { -1 } else { 1 };
    if (a.numerator < 0) != (b.numerator < 0) { out = sign; return true; }
    loop {
        let p = x / y; let q = u / v; if p != q { out = if p < q { -sign } else { sign }; return true; }
        let r = x % y; let s = u % v;
        if r == 0 || s == 0 { out = if r == s { 0 } else { if r == 0 { -sign } else { sign } }; return true; }
        x = y; y = r; u = v; v = s; sign = -sign;
    }
}

inline fn neg(a: Fraction, out: Fraction&) -> i64 {
    if a.denominator == 0 { return 1; }
    if a.numerator == -9223372036854775807 - 1 { return 2; }
    return reduce_fraction(-a.numerator, a.denominator, out);
}

inline fn recip(a: Fraction, out: Fraction&) -> i64 {
    if a.numerator == 0 { return 1; }
    return reduce_fraction(a.denominator, a.numerator, out);
}

inline fn add(a: Fraction, b: Fraction, out: Fraction&) -> i64 {
    if a.denominator == 0 || b.denominator == 0 { return 1; }
    var ra = Fraction { .. }; var rb = Fraction { .. };
    let rc1 = reduce_fraction(a.numerator, a.denominator, ra); if rc1 != 0 { return rc1; }
    let rc2 = reduce_fraction(b.numerator, b.denominator, rb); if rc2 != 0 { return rc2; }
    let g = gcd(ra.denominator as! u64, rb.denominator as! u64) as! i64;
    let d1 = ra.denominator / g;
    let d2 = rb.denominator / g;
    var t1: i64 = 0; var t2: i64 = 0; var num: i64 = 0; var den: i64 = 0;
    if !checked_mul_i64(ra.numerator, d2, t1) { return 2; }
    if !checked_mul_i64(rb.numerator, d1, t2) { return 2; }
    if !checked_add_i64(t1, t2, num) { return 2; }
    if !checked_mul_i64(ra.denominator, d2, den) { return 2; }
    return reduce_fraction(num, den, out);
}

inline fn sub(a: Fraction, b: Fraction, out: Fraction&) -> i64 {
    var nb = Fraction { .. };
    let rc = neg(b, nb); if rc != 0 { return rc; }
    return add(a, nb, out);
}

inline fn mul(a: Fraction, b: Fraction, out: Fraction&) -> i64 {
    if a.denominator == 0 || b.denominator == 0 { return 1; }
    var ra = Fraction { .. }; var rb = Fraction { .. };
    let rc1 = reduce_fraction(a.numerator, a.denominator, ra); if rc1 != 0 { return rc1; }
    let rc2 = reduce_fraction(b.numerator, b.denominator, rb); if rc2 != 0 { return rc2; }
    let g1 = gcd(magnitude(ra.numerator), rb.denominator as! u64) as! i64;
    let g2 = gcd(magnitude(rb.numerator), ra.denominator as! u64) as! i64;
    var num: i64 = 0; var den: i64 = 0;
    if !checked_mul_i64(ra.numerator / g1, rb.numerator / g2, num) { return 2; }
    if !checked_mul_i64(ra.denominator / g2, rb.denominator / g1, den) { return 2; }
    return reduce_fraction(num, den, out);
}

inline fn div(a: Fraction, b: Fraction, out: Fraction&) -> i64 {
    var rb = Fraction { .. };
    let rc = recip(b, rb); if rc != 0 { return rc; }
    return mul(a, rb, out);
}
