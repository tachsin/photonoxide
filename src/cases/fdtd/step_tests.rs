//! The FDTD time step's rounding, decided exactly: whether a computed Δt = fl(C / fl(√b)) is above
//! the exact C/√b, and by how much, compared in integers with no rounding. `StepRounding.lean` in
//! `proofs/` proves the bounds for every b and C in a model of binary64 rounding (proofs/README.md);
//! these tests check that this machine's `f64::sqrt` is the correctly rounded square root the model
//! assumes, exhaustively over windows of the inputs where the bounds are tightest, and on random
//! and chosen inputs, and find how close to the bounds the rounding comes, and on which b.

use std::cmp::Ordering;

use super::step::{step_from_bound, yee_bound};

/// 384 bits, little-endian limbs: enough for p²·b (at most 159 bits) shifted by up to 159.
#[derive(Clone, Copy, PartialEq, Eq, Debug)]
struct Big([u64; 6]);

impl Big {
    fn new(x: u64) -> Big {
        let mut a = [0; 6];
        a[0] = x;
        Big(a)
    }

    fn mul(self, m: u64) -> Big {
        let mut out = [0; 6];
        let mut carry = 0u128;
        for (o, &a) in out.iter_mut().zip(&self.0) {
            let t = u128::from(a) * u128::from(m) + carry;
            *o = t as u64;
            carry = t >> 64;
        }
        assert_eq!(carry, 0, "overflow");
        Big(out)
    }

    fn shl(self, k: u32) -> Big {
        let (limbs, bits) = ((k / 64) as usize, k % 64);
        let mut out = [0u64; 6];
        for i in (0..6).rev() {
            if i < limbs {
                continue;
            }
            let j = i - limbs;
            let mut v = self.0[j] << bits;
            if bits > 0 && j > 0 {
                v |= self.0[j - 1] >> (64 - bits);
            }
            out[i] = v;
        }
        assert_eq!(
            Big(out).bits(),
            self.bits() + k * u32::from(self.bits() > 0),
            "overflow"
        );
        Big(out)
    }

    fn bits(self) -> u32 {
        (0..6)
            .rev()
            .find(|&i| self.0[i] != 0)
            .map_or(0, |i| 64 * i as u32 + 64 - self.0[i].leading_zeros())
    }

    fn cmp(self, other: Big) -> Ordering {
        self.0.iter().rev().cmp(other.0.iter().rev())
    }

    fn sub(self, other: Big) -> Big {
        let mut out = [0; 6];
        let mut borrow = false;
        for i in 0..6 {
            let (d, b1) = self.0[i].overflowing_sub(other.0[i]);
            let (d, b2) = d.overflowing_sub(u64::from(borrow));
            out[i] = d;
            borrow = b1 || b2;
        }
        assert!(!borrow, "negative");
        Big(out)
    }

    /// The value as f64 · 2^k: its top 64 bits rounded to f64, and k.
    fn approx(self) -> (f64, i32) {
        let n = self.bits();
        if n <= 64 {
            return (self.0[0] as f64, 0);
        }
        let shift = n - 64;
        let (limbs, bits) = ((shift / 64) as usize, shift % 64);
        let mut top = self.0[limbs] >> bits;
        if bits > 0 && limbs + 1 < 6 {
            top |= self.0[limbs + 1] << (64 - bits);
        }
        (top as f64, shift as i32)
    }
}

/// 2^k as f64, for k in the normal range.
fn pow2(k: i32) -> f64 {
    assert!((-1022..=1023).contains(&k));
    f64::from_bits(((1023 + k) as u64) << 52)
}

/// x = m·2^e with m an integer, for a positive finite x (normal or subnormal).
fn split(x: f64) -> (u64, i32) {
    assert!(x > 0.0 && x.is_finite());
    let bits = x.to_bits();
    let exp = ((bits >> 52) & 0x7ff) as i32;
    let frac = bits & ((1 << 52) - 1);
    if exp == 0 {
        (frac, -1074)
    } else {
        (frac | 1 << 52, exp - 1075)
    }
}

/// p²·b and c² as integers on a common exponent, or their order when their leading bits are
/// more than one place apart.
fn aligned(p: f64, b: f64, c: f64) -> Result<(Big, Big), Ordering> {
    let ((mp, ep), (mb, eb), (mc, ec)) = (split(p), split(b), split(c));
    let (l, el) = (Big::new(mp).mul(mp).mul(mb), 2 * ep + eb);
    let (r, er) = (Big::new(mc).mul(mc), 2 * ec);
    let (tl, tr) = (l.bits() as i32 + el, r.bits() as i32 + er);
    if (tl - tr).abs() > 1 {
        return Err(tl.cmp(&tr));
    }
    // leading bits at most one place apart: the exponents differ by at most 160
    Ok(if el >= er {
        (l.shl((el - er) as u32), r)
    } else {
        (l, r.shl((er - el) as u32))
    })
}

/// The exact order of p²·b and c², for positive finite p, b and c: p against c/√b.
fn cmp_sq(p: f64, b: f64, c: f64) -> Ordering {
    match aligned(p, b, c) {
        Ok((l, r)) => l.cmp(r),
        Err(o) => o,
    }
}

/// How many f64 values lie in (c/√b, q]: 0 when q ≤ c/√b, 1 when q is the first above it.
fn floats_above(q: f64, b: f64, c: f64) -> u32 {
    let mut n = 0;
    let mut x = q;
    while x > 0.0 && cmp_sq(x, b, c) == Ordering::Greater {
        n += 1;
        x = x.next_down();
    }
    n
}

/// δ = q√b/c − 1, the relative overshoot of q over c/√b (negative below it), to about 16
/// digits: (q²b − c²)/(2c²), whose next term, −(q²b/c² − 1)²/8, is below 10⁻³².
fn overshoot(q: f64, b: f64, c: f64) -> f64 {
    let (l, r) = aligned(q, b, c).expect("q is within a factor 2 of c/√b");
    let (d, sign) = match l.cmp(r) {
        Ordering::Less => (r.sub(l), -1.0),
        _ => (l.sub(r), 1.0),
    };
    if d.bits() == 0 {
        return 0.0;
    }
    let ((dm, dk), (rm, rk)) = (d.approx(), r.approx());
    sign * dm / rm * pow2(dk - rk) / 2.0
}

/// A deterministic generator, splitmix64.
struct Rng(u64);

impl Rng {
    fn new(seed: u64) -> Rng {
        Rng(seed)
    }

    fn next(&mut self) -> u64 {
        self.0 = self.0.wrapping_add(0x9e37_79b9_7f4a_7c15);
        let mut z = self.0;
        z = (z ^ (z >> 30)).wrapping_mul(0xbf58_476d_1ce4_e5b9);
        z = (z ^ (z >> 27)).wrapping_mul(0x94d0_49bb_1331_11eb);
        z ^ (z >> 31)
    }

    /// A positive normal f64 with the biased exponent in `exps` and a uniform mantissa.
    fn normal(&mut self, exps: std::ops::RangeInclusive<u64>) -> f64 {
        let span = exps.end() - exps.start() + 1;
        let e = exps.start() + self.next() % span;
        f64::from_bits(e << 52 | self.next() >> 12)
    }
}

const FRAC: u64 = (1 << 52) - 1;

/// A positive normal f64's mantissa with its leading 1, shifted left by `shift`.
fn mantissa(x: f64, shift: u32) -> u64 {
    ((x.to_bits() & FRAC) | 1 << 52) << shift
}

/// The biased exponent of a positive f64.
fn exponent(x: f64) -> u64 {
    x.to_bits() >> 52
}

/// Whether r = fl(√b), rounded to nearest, for a positive normal b, as a statement about
/// integers. With b in [4ᵏ, 4ᵏ⁺¹) written b = mb·2²ᵏ⁻⁵² (mb in [2⁵², 2⁵⁴)), √b is in [2ᵏ, 2ᵏ⁺¹),
/// and so is fl(√b): at b just below 4ᵏ⁺¹, √b < 2ᵏ⁺¹ − 2ᵏ⁻⁵³, which rounds down. In that binade
/// r = mr·2ᵏ⁻⁵², its neighbours are 2ᵏ⁻⁵² away, and r is the nearest exactly when
/// |√b − r| < 2ᵏ⁻⁵³, that is (2mr − 1)² < mb·2⁵⁴ < (2mr + 1)². (At r = 2ᵏ the lower bound is
/// looser than the neighbour's midpoint, but √b ≥ 2ᵏ there anyway.) No tie: mb·2⁵⁴ is even and
/// (2mr ± 1)² odd.
fn sqrt_rounds_to(b: f64, r: f64) -> bool {
    let e = exponent(b) as i64 - 1023;
    let k = e.div_euclid(2);
    if !(r > 0.0 && r.is_normal() && exponent(r) as i64 == k + 1023) {
        return false;
    }
    let mb = (mantissa(b, (e - 2 * k) as u32) as u128) << 54;
    let mr = mantissa(r, 0) as u128;
    (2 * mr - 1) * (2 * mr - 1) < mb && mb < (2 * mr + 1) * (2 * mr + 1)
}

/// What a search found: how many values it tried, how many came out above the exact c/√b, the
/// most f64 values above it, and the largest overshoot with its b and c.
#[derive(Debug, Default)]
struct Found {
    tried: u64,
    above: u64,
    most_floats_above: u32,
    worst: f64,
    worst_at: (f64, f64),
    /// Δt subnormal or zero: an absolute rounding, left out of `worst`.
    subnormal: u64,
    /// The first b and c whose Δt was two f64 values above c/√b.
    two_at: Option<(f64, f64)>,
}

impl Found {
    fn try_one(&mut self, b: f64, c: f64) {
        let q = step_from_bound(b, c);
        self.tried += 1;
        if q < f64::MIN_POSITIVE {
            self.subnormal += 1;
            return;
        }
        let n = floats_above(q, b, c);
        if n > 0 {
            self.above += 1;
            let d = overshoot(q, b, c);
            if d > self.worst {
                self.worst = d;
                self.worst_at = (b, c);
            }
        }
        if n == 2 && self.two_at.is_none() {
            self.two_at = Some((b, c));
        }
        self.most_floats_above = self.most_floats_above.max(n);
    }
}

const U: f64 = 1.0 / 9_007_199_254_740_992.0; // 2⁻⁵³

#[test]
fn exact_comparisons() {
    // 3²·4 = 36 = 6²
    assert_eq!(cmp_sq(3.0, 4.0, 6.0), Ordering::Equal);
    assert_eq!(cmp_sq(3.0_f64.next_up(), 4.0, 6.0), Ordering::Greater);
    assert_eq!(cmp_sq(3.0_f64.next_down(), 4.0, 6.0), Ordering::Less);
    // 0.5 against 1/√5 = 0.447...: above; 0.4: below
    assert_eq!(cmp_sq(0.5, 5.0, 1.0), Ordering::Greater);
    assert_eq!(cmp_sq(0.4, 5.0, 1.0), Ordering::Less);
    // far apart exponents
    assert_eq!(cmp_sq(1e-300, 1e300, 1.0), Ordering::Less);
    assert_eq!(cmp_sq(1.0, f64::MIN_POSITIVE, 1e-200), Ordering::Greater);
    assert_eq!(floats_above(3.0, 4.0, 6.0), 0);
    assert_eq!(floats_above(3.0_f64.next_up().next_up(), 4.0, 6.0), 2);
    // 0.2 as f64 is 0.2 + 1.11e-17: δ = 5.55e-17
    let d = overshoot(0.2, 25.0, 1.0);
    assert!((d - 5.551_115_123_125_783e-17).abs() < 1e-30, "{d:e}");
}

/// At C = 1, b = 25: √25 = 5 exactly, and 1/5 rounds up to 0.2000000000000000111.
#[test]
fn courant_one_overshoots_at_25() {
    let q = step_from_bound(25.0, 1.0);
    assert_eq!(q, 0.2);
    assert_eq!(floats_above(q, 25.0, 1.0), 1);
    assert!(overshoot(q, 25.0, 1.0) > 0.0);
}

/// Random b over every normal exponent and random C in (0, 1]: Δt is never more than two
/// f64 values above c/√b, and its overshoot is below 2u = 2⁻⁵²; at C = 1, below 1.5u.
#[test]
fn random_bounds_and_courants() {
    let mut rng = Rng::new(1);
    let (mut any, mut one) = (Found::default(), Found::default());
    for i in 0..4_000_000u64 {
        let b = rng.normal(1..=2046);
        let c = if i % 2 == 0 {
            1.0
        } else {
            rng.normal(1..=1022)
        };
        if c == 1.0 {
            one.try_one(b, c)
        } else {
            any.try_one(b, c)
        }
    }
    println!("C = 1: {one:?}\nC in (0, 1): {any:?}");
    assert!(any.most_floats_above <= 2 && one.most_floats_above <= 2);
    assert!(any.worst < 2.0 * U && one.worst < 1.5 * U);
}

/// The edges of the binades, where the rounding errors are largest relative to the value:
/// b just above and below 1, 2 and 4 (every 4ᵏ behaves as 1, every 2·4ᵏ as 2), with C = 1
/// and with C's mantissa near 1 and near 2, 2²⁰ mantissas each.
#[test]
fn binade_edges() {
    let mut found = Found::default();
    let courants = [1.0, 0.5, 1.0_f64.next_down(), 0.5_f64.next_up(), 0.75];
    for base in [1.0f64, 2.0, 4.0] {
        for i in 1..=(1u64 << 20) {
            let up = f64::from_bits(base.to_bits() + i);
            let down = f64::from_bits(base.to_bits() - i);
            for c in courants {
                found.try_one(up, c);
                found.try_one(down, c);
            }
        }
    }
    println!("{found:?}");
    assert!(found.most_floats_above <= 2 && found.worst < 2.0 * U);
}

/// The largest overshoot at C = 1: b the largest f64 whose square root rounds to r, so that
/// √b is as far above r as it can be, for r = 1 + m·2⁻⁵² over random m. 1.5u is the bound;
/// this is how close it gets.
#[test]
fn worst_at_courant_one() {
    let mut rng = Rng::new(2);
    let mut found = Found::default();
    for _ in 0..2_000_000 {
        let r = f64::from_bits(1.0f64.to_bits() + (rng.next() >> 12) % (1 << 50));
        // the largest b with √b rounding to r: (r + ulp/2)² rounded down, then stepped
        let h = (r.next_up() - r) / 2.0;
        let mut b = (r + h) * (r + h);
        while b.sqrt() > r {
            b = b.next_down();
        }
        while b.next_up().sqrt() == r {
            b = b.next_up();
        }
        found.try_one(b, 1.0);
    }
    println!("{found:?} δ/u = {}", found.worst / U);
    assert!(found.most_floats_above <= 2 && found.worst < 1.5 * U);
}

/// A subnormal C, or a b near f64::MAX with a small C, rounds Δt to zero.
#[test]
fn zero_step() {
    assert_eq!(step_from_bound(4.0, 5e-324), 0.0);
    assert_eq!(step_from_bound(f64::MAX, f64::MIN_POSITIVE), 0.0);
}

fn show(b: f64) {
    let q = step_from_bound(b, 1.0);
    let d = overshoot(q, b, 1.0);
    println!(
        "b = {b:e} ({:#018x}), dt = {q:e} ({:#018x}), f64 above: {}, delta = {d:e} = {} u",
        b.to_bits(),
        q.to_bits(),
        floats_above(q, b, 1.0),
        d / U
    );
}

/// Witnesses at C = 1, printed: b = 25, the worst b `worst_at_courant_one` found, and the
/// first three b from 1.058 up whose Δt is two f64 values above 1/√b.
#[test]
fn witnesses() {
    assert_eq!(
        floats_above(
            step_from_bound(1.008_024_838_166_840_9, 1.0),
            1.008_024_838_166_840_9,
            1.0
        ),
        2
    );
    show(25.0);
    show(1.008_024_838_166_840_9);
    let mut b = 1.058f64;
    let mut shown = 0;
    while shown < 3 {
        if floats_above(step_from_bound(b, 1.0), b, 1.0) == 2 {
            show(b);
            shown += 1;
        }
        b = b.next_up();
    }
}

/// Uniform cells d on 1, 2 and 3 axes at C = 1, d from 1 nm to 1 µm by 1 nm and 1/k µm for
/// k up to 1000: the effective Courant number Δt·√D/d against 1, exactly, with Yee's bound
/// as `yee_bound` sums it (its own rounding included).
#[test]
fn uniform_grids() {
    let (mut tried, mut above, mut worst, mut worst_at) = (0, 0, 0.0f64, (0.0, 0));
    let cells = (1..=1000)
        .map(|k| k as f64 * 0.001)
        .chain((1..=1000).map(|k| 1.0 / k as f64));
    for d in cells {
        for axes in 1..=3usize {
            let q = step_from_bound(yee_bound(&vec![d; axes]), 1.0);
            let dim = axes as f64;
            tried += 1;
            if cmp_sq(q, dim, d) == Ordering::Greater {
                above += 1;
                let o = overshoot(q, dim, d);
                if o > worst {
                    (worst, worst_at) = (o, (d, axes));
                }
            }
        }
    }
    println!(
        "{tried} grids, {above} past C = 1, worst delta = {worst:e} = {} u at d = {} um on {} axes",
        worst / U,
        worst_at.0,
        worst_at.1
    );
    assert!(above > 0, "C = 1 passes the exact limit on some grids");
}

/// Just below C = 1: at C = 1 − u, Δt·√b can still pass 1; at C = 1 − 2u, never (δ < 2u).
#[test]
fn just_below_one() {
    let mut rng = Rng::new(3);
    let (c1, c2) = (1.0f64.next_down(), 1.0f64.next_down().next_down());
    let (mut past1, mut past2) = (0, 0);
    for _ in 0..2_000_000 {
        let b = rng.normal(1..=2046);
        past1 += u32::from(cmp_sq(step_from_bound(b, c1), b, 1.0) == Ordering::Greater);
        past2 += u32::from(cmp_sq(step_from_bound(b, c2), b, 1.0) == Ordering::Greater);
    }
    println!("past 1 at C = 1 - u: {past1}, at C = 1 - 2u: {past2}, of 2000000");
    assert_eq!(past2, 0);
}

/// This machine's `f64::sqrt` is the correctly rounded square root `StepRounding.lean` assumes:
/// it meets `sqrt_rounds_to`, and its neighbours don't, on random b over every normal exponent.
#[test]
fn native_sqrt_meets_the_spec() {
    let mut rng = Rng::new(4);
    for i in 0..2_000_000u64 {
        let b = match i {
            0 => 4.0f64.next_down(),
            1 => 3.0,
            _ => rng.normal(1..=2046),
        };
        let r = b.sqrt();
        assert!(sqrt_rounds_to(b, r), "{b:e}");
        assert!(!sqrt_rounds_to(b, r.next_up()) && !sqrt_rounds_to(b, r.next_down()));
    }
}

/// mq = q·2⁵⁴ for q in [1/4, 1].
fn step_int(q: f64) -> u128 {
    assert!((0.25..=1.0).contains(&q));
    if q == 1.0 {
        1 << 54
    } else {
        mantissa(q, (exponent(q) - 1021) as u32) as u128
    }
}

/// The bounds as integer inequalities in r = fl(√b), for every r in windows of the band
/// [1, 2) where they are tightest (its ends, and around the worst r found): Δt from the
/// machine's division of C by r, and fl(√b) < r + 2⁻⁵³. Exhaustive over these r and C, and exact.
#[test]
fn root_windows_exhaustive() {
    let check = |c: f64, r: f64| {
        let mc = if c == 1.0 {
            1u128 << 53
        } else {
            mantissa(c, 0) as u128
        };
        let q = c / r;
        let up = 2 * mantissa(r, 0) as u128 + 1;
        assert!(
            step_int(q) * up < 4 * mc * ((1 << 52) + 1),
            "δ ≥ 2u: {c:e}, {r:e}"
        );
        let p = q.next_down().next_down();
        assert!(
            p < 0.25 || step_int(p) * up < mc << 54,
            "three above: {c:e}, {r:e}"
        );
        if c == 1.0 {
            assert!(step_int(q) * up < ((1 << 54) + 3) << 53, "δ ≥ 1.5u: {r:e}");
        }
    };
    let near = |first: u64, k: u32| (0..1u64 << k).map(move |i| f64::from_bits(first + i));
    let (one, two) = (1.0f64.to_bits(), 2.0f64.to_bits());
    let worst = 1.004_004_401_467_862_4f64.to_bits();
    for r in near(one, 24)
        .chain(near(two - (1 << 24), 24))
        .chain(near(worst - (1 << 23), 24))
    {
        check(1.0, r);
    }
    for c in near(one - (1 << 8) + 1, 8).chain(near(0.5f64.to_bits(), 8)) {
        for r in near(one, 16).chain(near(two - (1 << 16), 16)) {
            check(c, r);
        }
    }
}
