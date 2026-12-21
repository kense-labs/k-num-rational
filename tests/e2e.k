import std;
import num_rational from "..";
fn main() {
    var a = num_rational::Fraction { .. }; let hi = 9223372036854775807; let lo = -hi - 1;
    assert(num_rational::reduce_fraction(lo, lo, a) == 0 && a.numerator == 1 && a.denominator == 1);
    assert(num_rational::reduce_fraction(0, lo, a) == 0 && a.numerator == 0 && a.denominator == 1);
    assert(num_rational::reduce_fraction(-6, -9, a) == 0 && a.numerator == 2 && a.denominator == 3);
    assert(num_rational::rational_diagnostic(num_rational::reduce_fraction(1, 0, a)) == "zero denominator" && a.numerator == 2);
    assert(num_rational::reduce_fraction(lo, -1, a) == 2 && num_rational::reduce_fraction(1, lo, a) == 2 && a.denominator == 3);
    var b = num_rational::Fraction { .. }; var c = 0;
    assert(num_rational::reduce_fraction(hi - 1, hi, a) == 0 && num_rational::reduce_fraction(hi - 2, hi - 1, b) == 0 && num_rational::compare(a, b, c) && c == 1);
    for i in 17 { for j in 17 { for x in 1..8 { for y in 1..8 {
        let p = i - 8; let q = j - 8; assert(num_rational::reduce_fraction(p, x, a) == 0 && num_rational::reduce_fraction(q, y, b) == 0 && num_rational::compare(a, b, c));
        assert(c == (if p * y < q * x { -1 } else { if p * y == q * x { 0 } else { 1 } }));
    } } } }
    var r = num_rational::Fraction { .. };
    assert(num_rational::reduce_fraction(1, 2, a) == 0 && num_rational::reduce_fraction(1, 3, b) == 0);
    assert(num_rational::add(a, b, r) == 0 && r.numerator == 5 && r.denominator == 6);
    assert(num_rational::sub(a, b, r) == 0 && r.numerator == 1 && r.denominator == 6);
    assert(num_rational::mul(a, b, r) == 0 && r.numerator == 1 && r.denominator == 6);
    assert(num_rational::div(a, b, r) == 0 && r.numerator == 3 && r.denominator == 2);
    assert(num_rational::neg(a, r) == 0 && r.numerator == -1 && r.denominator == 2);
    assert(num_rational::recip(b, r) == 0 && r.numerator == 3 && r.denominator == 1);
    assert(num_rational::recip(num_rational::Fraction { 0, 1 }, r) == 1);
    print("E2E OK");
}
